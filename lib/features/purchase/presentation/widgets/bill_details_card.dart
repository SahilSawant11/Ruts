import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
// import '../../../../shared/widgets/badges/status_chip.dart';
import '../../../masters/data/models/supplier_dto.dart';
import '../../data/purchase_providers.dart';
import '../purchase_form_controller.dart';

/// Inward metadata strip at the top of the purchase workbench.
/// Embraces the app's pebble aesthetic: soft pill tags, rounded chips,
/// purple accents, and a high-density compact row matching InvoiceDetailsCard.
class BillDetailsCard extends ConsumerStatefulWidget {
  const BillDetailsCard({super.key, this.compact = true});

  final bool compact;

  @override
  ConsumerState<BillDetailsCard> createState() => _BillDetailsCardState();
}

class _BillDetailsCardState extends ConsumerState<BillDetailsCard> {
  final _challanController = TextEditingController();
  final _tpController = TextEditingController();
  final _vehicleController = TextEditingController();
  final _remarkController = TextEditingController();
  final _tpFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _show(ref.read(purchaseFormControllerProvider));
  }

  @override
  void dispose() {
    _challanController.dispose();
    _tpController.dispose();
    _vehicleController.dispose();
    _remarkController.dispose();
    _tpFocus.dispose();
    super.dispose();
  }

  /// Makes the boxes show what the bill holds. After a save or a clear the
  /// bill is empty, and an old number left on screen would look entered.
  void _show(PurchaseFormState form) {
    for (final (box, value) in [
      (_challanController, form.challanNo),
      (_tpController, form.tpNo),
      (_vehicleController, form.stNo),
      (_remarkController, form.noteNo),
    ]) {
      if (box.text.trim() != (value ?? '').trim()) box.text = value ?? '';
    }
  }

  String _today() {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')}-${months[now.month - 1]}-${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final form = ref.read(purchaseFormControllerProvider.notifier);
    final formState = ref.watch(purchaseFormControllerProvider);
    final tpMissing = ref.watch(purchaseTpMissingProvider);
    ref.listen(purchaseFormControllerProvider, (previous, next) {
      _show(next);
      // Typing a number, or starting a new bill, takes the red mark away.
      if (tpMissing && previous?.tpNo != next.tpNo || next.supplierId == null && previous?.supplierId != null) {
        ref.read(purchaseTpMissingProvider.notifier).state = false;
      }
    });
    ref.listen(purchaseTpMissingProvider, (_, missing) {
      if (missing) _tpFocus.requestFocus();
    });
    // final pendingSyncAsync = ref.watch(pendingPurchaseSyncCountProvider);

    final isDark = AppColors.isDark(context);
    final stripBg = isDark ? AppColors.surfaceFor(context) : AppColors.surfaceAltFor(context);
    final borderColor = AppColors.borderFor(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 7),
      decoration: BoxDecoration(
        color: stripBg,
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Row(
        children: [
          // Bill No
          _MetaField(
            label: 'BILL NO',
            child: Text(
              formState.billNo ?? 'AUTO',
              style: AppTypography.mono.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimaryFor(context),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _divider(borderColor),

          // Distributor (interactive pebble dropdown)
          Expanded(
            flex: 3,
            child: _SupplierField(ref: ref),
          ),
          _divider(borderColor),

          // Challan No (Inline editable field)
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'INVOICE NO',
                  style: AppTypography.label.copyWith(
                    fontSize: 9.5,
                    letterSpacing: 0.5,
                    color: AppColors.textSecondaryFor(context),
                  ),
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: 24,
                  child: TextField(
                    controller: _challanController,
                    onChanged: form.setChallanNo,
                    style: AppTypography.mono.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimaryFor(context),
                    ),
                    decoration: InputDecoration(
                      hintText: 'CHL-88142',
                      hintStyle: AppTypography.bodyMuted.copyWith(fontSize: 11),
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          _divider(borderColor),

          // Date
          _MetaField(
            label: 'DATE',
            value: _today(),
          ),
          _divider(borderColor),

          // Pay Mode Pill
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'PAY MODE',
                  style: AppTypography.label.copyWith(
                    fontSize: 9.5,
                    letterSpacing: 0.5,
                    color: AppColors.textSecondaryFor(context),
                  ),
                ),
                const SizedBox(height: 2),
                PopupMenuButton<String>(
                  tooltip: 'Change Payment Mode',
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    side: BorderSide(color: AppColors.borderFor(context)),
                  ),
                  color: AppColors.backgroundFor(context),
                  onSelected: form.setPayMode,
                  itemBuilder: (ctx) => [
                    const PopupMenuItem(value: 'Credit', child: Text('Credit')),
                    const PopupMenuItem(value: 'Cash', child: Text('Cash')),
                    const PopupMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer')),
                  ],
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoftFor(context),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            formState.payMode.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.primaryInk,
                              fontWeight: FontWeight.w800,
                              fontSize: 10.5,
                              fontFamily: AppTypography.mono.fontFamily,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const AppIcon(AppIcons.arrowDropDown, size: 14, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Trailing: Offline status badge if queued (commented out for offline MVP)
          // pendingSyncAsync.maybeWhen(
          //   data: (count) => count > 0
          //       ? const StatusChip(label: 'Queued offline', tone: StatusChipTone.neutral)
          //       : const SizedBox.shrink(),
          //   orElse: () => const SizedBox.shrink(),
          // ),
        ],
      ),
        const SizedBox(height: 7),
        Row(children: [
          Expanded(
            flex: 3,
            child: _InlineBox(
                label: 'TP NO *',
                hint: 'TP-2026-0091',
                controller: _tpController,
                onChanged: form.setTpNo,
                focusNode: _tpFocus,
                error: tpMissing),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            flex: 3,
            child: _InlineBox(
                label: 'VEHICLE NO', hint: 'MH12-PS-0211', controller: _vehicleController, onChanged: form.setStNo),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            flex: 4,
            child: _InlineBox(label: 'REMARK', hint: 'Optional', controller: _remarkController, onChanged: form.setNoteNo),
          ),
        ]),
      ]),
    );
  }

  Widget _divider(Color color) {
    return Container(
      width: 1,
      height: 22,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: color,
    );
  }
}

/// A labelled box in the strip, typed into directly.
class _InlineBox extends StatelessWidget {
  const _InlineBox({
    required this.label,
    required this.hint,
    required this.controller,
    required this.onChanged,
    this.focusNode,
    this.error = false,
  });
  final String label, hint;
  final FocusNode? focusNode;
  final bool error;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm), borderSide: BorderSide(color: color));
    return Row(children: [
      Text(
        label,
        style: AppTypography.label.copyWith(
          fontSize: 9.5,
          letterSpacing: 0.5,
          color: error ? AppColors.danger : AppColors.textSecondaryFor(context),
        ),
      ),
      const SizedBox(width: 6),
      Expanded(
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged: (v) => onChanged(v.trim()),
          textInputAction: TextInputAction.next,
          style: AppTypography.mono.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimaryFor(context),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.bodyMuted.copyWith(fontSize: 11, color: AppColors.textMutedFor(context)),
            isDense: true,
            filled: true,
            fillColor: AppColors.backgroundFor(context),
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            border: border(AppColors.borderFor(context)),
            enabledBorder: border(error ? AppColors.danger : AppColors.borderFor(context)),
            focusedBorder: border(error ? AppColors.danger : AppColors.primary),
          ),
        ),
      ),
    ]);
  }
}

class _MetaField extends StatelessWidget {
  const _MetaField({
    required this.label,
    this.value,
    this.child,
  });

  final String label;
  final String? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: AppTypography.label.copyWith(
            fontSize: 9.5,
            letterSpacing: 0.5,
            color: AppColors.textSecondaryFor(context),
          ),
        ),
        const SizedBox(height: 2),
        if (child != null)
          child!
        else
          Text(
            value ?? '—',
            style: AppTypography.body.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimaryFor(context),
            ),
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }
}

class _SupplierField extends StatelessWidget {
  const _SupplierField({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final suppliersAsync = ref.watch(suppliersProvider);
    final selectedId = ref.watch(purchaseFormControllerProvider).supplierId;

    return suppliersAsync.when(
      loading: () => const _MetaField(label: 'DISTRIBUTOR', value: 'Loading…'),
      error: (_, __) => const _MetaField(label: 'DISTRIBUTOR', value: 'Could not load'),
      data: (suppliers) {
        final matches = suppliers.where((s) => s.id == selectedId);
        final selected = matches.isEmpty ? null : matches.first;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'DISTRIBUTOR',
              style: AppTypography.label.copyWith(
                fontSize: 9.5,
                letterSpacing: 0.5,
                color: AppColors.textSecondaryFor(context),
              ),
            ),
            const SizedBox(height: 2),
            PopupMenuButton<SupplierDto?>(
              tooltip: 'Select Distributor',
              initialValue: selected,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                side: BorderSide(color: AppColors.borderFor(context)),
              ),
              color: AppColors.backgroundFor(context),
              onSelected: (supplier) {
                ref.read(purchaseFormControllerProvider.notifier).setSupplier(supplier?.id);
              },
              itemBuilder: (context) => [
                for (final s in suppliers)
                  PopupMenuItem<SupplierDto?>(
                    value: s,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            s.name,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: s.id == selectedId ? FontWeight.w700 : FontWeight.w500,
                              color: s.id == selectedId ? AppColors.primary : AppColors.textPrimaryFor(context),
                            ),
                          ),
                        ),
                        if (s.contactNo != null && s.contactNo!.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Text(
                            s.contactNo!,
                            style: AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(context)),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      selected?.name ?? 'Select Distributor',
                      style: AppTypography.body.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: selected != null ? AppColors.primary : AppColors.textSecondaryFor(context),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 4),
                  AppIcon(
                    AppIcons.unfoldMore,
                    size: 14,
                    color: AppColors.textSecondaryFor(context),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
