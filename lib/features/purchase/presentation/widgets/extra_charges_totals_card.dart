import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/format/money.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../../../dashboard/data/dashboard_providers.dart';
import '../../../inventory/data/inventory_providers.dart';
import '../../../masters/data/masters_providers.dart';
import '../../data/models/create_purchase_request.dart';
import '../../data/purchase_providers.dart';
import '../purchase_cart_controller.dart';
import '../purchase_form_controller.dart';
import '../../../../shared/keyboard/screen_key_guard.dart';
import '../../../reports/data/report_refresh.dart';
import 'purchase_quick_add_bar.dart';

/// Settlement, extra charges and actions card for Purchase,
/// styled in the app's signature pebble card aesthetic matching PaymentCard.
class ExtraChargesTotalsCard extends ConsumerStatefulWidget {
  /// Fill the available height: fields scroll, buttons stay pinned at the
  /// bottom (keeps Save visible on short, scaled Windows screens).
  final bool fillHeight;

  const ExtraChargesTotalsCard({super.key, this.compact = true, this.fillHeight = false});

  final bool compact;

  @override
  ConsumerState<ExtraChargesTotalsCard> createState() => _ExtraChargesTotalsCardState();
}

class _ExtraChargesTotalsCardState extends ConsumerState<ExtraChargesTotalsCard> {
  final _discountController = TextEditingController(text: '0');
  final _vatController = TextEditingController(text: '0');
  final _otherController = TextEditingController(text: '0');
  final _tcsController = TextEditingController(text: '0');
  final _loadingFreightController = TextEditingController(text: '0');

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handleKeyEvent);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    for (final c in [
      _discountController,
      _vatController,
      _otherController,
      _tcsController,
      _loadingFreightController
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent || !screenOwnsKeyboard(context)) return false;
    final isF8 = event.logicalKey == LogicalKeyboardKey.f8 || event.physicalKey == PhysicalKeyboardKey.f8;
    final isEscape = event.logicalKey == LogicalKeyboardKey.escape || event.physicalKey == PhysicalKeyboardKey.escape;

    if (isF8) {
      if (!_isSaving) {
        _save();
      }
      return true;
    } else if (isEscape) {
      // Esc first closes an open suggestion list; only then offers to clear.
      if (PurchaseQuickAddBar.suggestionsOpen) return false;
      _clear();
      return true;
    }
    return false;
  }

  double _parse(String v) => double.tryParse(v) ?? 0;

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: isError ? AppColors.danger : AppColors.success),
    );
  }

  void _clear() {
    final cart = ref.read(purchaseCartControllerProvider);
    if (cart.isEmpty && _discountController.text == '0') return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.backgroundFor(ctx),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        title: const Row(
          children: [
            AppIcon(AppIcons.clearAll, color: AppColors.danger, size: 22),
            SizedBox(width: 8),
            Text('Discard Purchase Bill?'),
          ],
        ),
        content: const Text('This will clear all entered line items and extra charges for this bill.'),
        actions: [
          SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(ctx).pop()),
          DangerButton(
            label: 'Clear Bill',
            icon: AppIcons.delete,
            onPressed: () {
              ref.read(purchaseCartControllerProvider.notifier).clear();
              ref.read(purchaseFormControllerProvider.notifier).reset();
              for (final c in [
                _discountController,
                _vatController,
                _otherController,
                _tcsController,
                _loadingFreightController
              ]) {
                c.text = '0';
              }
              Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final cart = ref.read(purchaseCartControllerProvider);
    final form = ref.read(purchaseFormControllerProvider);

    if (cart.isEmpty) {
      _showSnack('Add at least one material line before saving.', isError: true);
      return;
    }
    if (form.supplierId == null) {
      _showSnack('Select a distributor before saving.', isError: true);
      return;
    }
    if ((form.tpNo ?? '').trim().isEmpty) {
      ref.read(purchaseTpMissingProvider.notifier)
        ..state = false
        ..state = true;
      _showSnack('Enter the TP No before saving.', isError: true);
      return;
    }
    final problem = form.problem(cart.itemsAmount);
    if (problem != null) {
      _showSnack(problem, isError: true);
      return;
    }

    setState(() => _isSaving = true);
    try {
      final netAmount = form.netAmount(cart.itemsAmount);

      final request = CreatePurchaseRequest(
        supplierId: form.supplierId!,
        billNo: form.billNo,
        challanNo: form.challanNo,
        noteNo: form.noteNo,
        payMode: form.payMode,
        tpNo: form.tpNo,
        tpDate: null,
        stNo: form.stNo,
        discount: form.discount,
        vat: form.vatAmount(cart.itemsAmount),
        stamp: form.otherCharges,
        tcs: form.tcsAmount(cart.itemsAmount),
        loadingFreight: form.loadingFreight,
        netAmount: netAmount,
        totalAmount: netAmount,
        lineItems: cart.items
            .map((i) => CreatePurchaseLineItemRequest(
                  materialId: i.materialId,
                  batchNo: i.batch,
                  packing: i.packing,
                  qty: i.qty,
                  rate: i.rate,
                  disPercent: i.discountPercent,
                  disAmount: i.discountAmount,
                  taxPercent: i.taxPercent,
                  taxAmount: i.taxAmount,
                  amount: i.amount,
                ))
            .toList(),
      );

      final result = await ref.read(purchaseRepositoryProvider).createPurchase(request);
      ref.invalidate(materialsListProvider);
      ref.invalidate(manufacturersListProvider);
      ref.invalidate(inventoryListProvider);
      ref.invalidate(inventoryOverviewProvider);
      ref.invalidate(inventoryManufacturerOptionsProvider);
      ref.invalidate(filteredInventoryOverviewProvider);
      ref.invalidate(dashboardSummaryProvider);
      ref.invalidate(dashboardSnapshotProvider);
      refreshStockReports(ref.invalidate);

      ref.read(purchaseCartControllerProvider.notifier).clear();
      ref.read(purchaseFormControllerProvider.notifier).reset();
      for (final c in [
        _discountController,
        _vatController,
        _otherController,
        _tcsController,
        _loadingFreightController
      ]) {
        c.text = '0';
      }

      if (!mounted) return;
      _showSnack(
        'Purchase saved successfully · ${result.lineItemCount} item(s) added to inventory.',
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      _showSnack(e.message, isError: true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemsAmount = ref.watch(purchaseCartControllerProvider).itemsAmount;
    final form = ref.watch(purchaseFormControllerProvider);
    final fields = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 2-column compact inputs
        Row(
          children: [
            Expanded(
              child: AppTextField(
                label: 'DISCOUNT',
                hint: '0',
                controller: _discountController,
                onChanged: (v) => ref.read(purchaseFormControllerProvider.notifier).setDiscount(_parse(v)),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppTextField(
                label: 'OTHER / BREAKAGE',
                hint: '0',
                controller: _otherController,
                onChanged: (v) => ref.read(purchaseFormControllerProvider.notifier).setOtherCharges(_parse(v)),
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xs),

        Row(
          children: [
            Expanded(
              child: AppTextField(
                label: 'VAT %',
                hint: '0',
                controller: _vatController,
                onChanged: (v) => ref.read(purchaseFormControllerProvider.notifier).setVatPercent(_parse(v)),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppTextField(
                label: 'TCS %',
                hint: '0',
                controller: _tcsController,
                onChanged: (v) => ref.read(purchaseFormControllerProvider.notifier).setTcsPercent(_parse(v)),
              ),
            ),
          ],
        ),
        // Rupee amounts the percentages work out to on this bill.
        Padding(
          padding: const EdgeInsets.only(top: 4, left: 2),
          child: Text(
            'VAT ${Money.inr(form.vatAmount(itemsAmount))} · TCS ${Money.inr(form.tcsAmount(itemsAmount))}',
            style: AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(context)),
          ),
        ),

        const SizedBox(height: AppSpacing.xs),

        AppTextField(
          label: 'LOADING / FREIGHT',
          hint: '0',
          controller: _loadingFreightController,
          onChanged: (v) => ref.read(purchaseFormControllerProvider.notifier).setLoadingFreight(_parse(v)),
        ),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundFor(context),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderFor(context)),
        boxShadow: AppColors.cardShadowFor(context),
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: widget.fillHeight ? MainAxisSize.max : MainAxisSize.min,
        children: [
          // Header
          Row(
            children: [
              const AppIcon(AppIcons.tune, size: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'Extra Charges & Settlement',
                style: AppTypography.sectionTitle.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimaryFor(context),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),
          if (widget.fillHeight) Expanded(child: SingleChildScrollView(child: fields)) else fields,
          const SizedBox(height: AppSpacing.md),

          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: _isSaving ? 'Saving…' : 'Save Bill',
                  shortcut: 'F8',
                  icon: AppIcons.save,
                  expand: true,
                  onPressed: _isSaving ? null : _save,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Tooltip(
                message: 'Discard / clear this purchase bill',
                child: SecondaryButton(
                  label: 'Clear',
                  icon: AppIcons.clearAll,
                  onPressed: _clear,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
