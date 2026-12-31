import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../cart_controller.dart';
import '../sales_checkout_service.dart';
import '../sales_providers.dart';
import '../../../../core/format/money.dart';
import '../../../../shared/keyboard/screen_key_guard.dart';
import 'scan_add_item_card.dart';
import '../../../../shared/widgets/hover/hover.dart';

/// Payment method selector, cash received input, and billing actions
/// in the app's signature pebble card aesthetic and brand styling.
class PaymentCard extends ConsumerStatefulWidget {
  const PaymentCard({super.key, this.compact = true});

  final bool compact;

  @override
  ConsumerState<PaymentCard> createState() => _PaymentCardState();
}

class _PaymentCardState extends ConsumerState<PaymentCard> {
  bool _isSaving = false;
  final _receivedController = TextEditingController();

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handleKeyEvent);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    _receivedController.dispose();
    super.dispose();
  }

  bool _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent || !screenOwnsKeyboard(context)) return false;
    final isF8 = event.logicalKey == LogicalKeyboardKey.f8 || event.physicalKey == PhysicalKeyboardKey.f8;
    final isEscape = event.logicalKey == LogicalKeyboardKey.escape || event.physicalKey == PhysicalKeyboardKey.escape;

    if (isF8) {
      if (!_isSaving) {
        _saveSale();
      }
      return true;
    } else if (isEscape) {
      // Esc first closes an open suggestion list; only then clears the bill.
      if (ScanAddItemCard.suggestionsOpen) return false;
      _clearBill();
      return true;
    }
    return false;
  }

  void _clearBill() {
    final cart = ref.read(cartControllerProvider);
    if (cart.isEmpty && _receivedController.text.isEmpty) {
      return;
    }
    ref.read(cartControllerProvider.notifier).clear();
    _receivedController.clear();
    _showSnack('All scanned sales records cleared (Esc).');
  }

  Future<void> _saveSale() async {
    final cart = ref.read(cartControllerProvider);
    if (cart.isEmpty) {
      _showSnack('Add at least one item before saving.', isError: true);
      return;
    }

    setState(() => _isSaving = true);
    try {
      final result = await ref.read(salesCheckoutServiceProvider).executeCheckout();
      _receivedController.clear();

      if (!mounted || result == null) return;
      _showSnack(
        'Bill ${result.billNo} saved successfully · ${result.lineItemCount} item(s).',
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      _showSnack(e.message, isError: true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.danger : AppColors.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final method = ref.watch(paymentMethodProvider);
    final totalAmount = ref.watch(cartControllerProvider.select((s) => s.totalAmount));
    final isEmpty = ref.watch(cartControllerProvider.select((s) => s.isEmpty));

    final receivedVal = double.tryParse(_receivedController.text.trim()) ?? 0.0;
    final changeDue = receivedVal > totalAmount && totalAmount > 0
        ? receivedVal - totalAmount
        : 0.0;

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
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            children: [
              const AppIcon(AppIcons.wallet, size: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'Payment',
                style: AppTypography.sectionTitle.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimaryFor(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          // 3-Pebble Method Tiles Grid
          Row(
            children: [
              Expanded(
                child: _methodTile(
                  label: 'Cash',
                  icon: AppIcons.cash,
                  method: PaymentMethod.cash,
                  selected: method == PaymentMethod.cash,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: _methodTile(
                  label: 'Card',
                  icon: AppIcons.creditCard,
                  method: PaymentMethod.card,
                  selected: method == PaymentMethod.card,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: _methodTile(
                  label: 'UPI',
                  icon: AppIcons.qrCode,
                  method: PaymentMethod.upi,
                  selected: method == PaymentMethod.upi,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          // Cash Received Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CASH RECEIVED',
                style: AppTypography.label.copyWith(
                  fontSize: 9.5,
                  letterSpacing: 0.5,
                  color: AppColors.textSecondaryFor(context),
                ),
              ),
              if (changeDue > 0)
                Text(
                  'Change: ${Money.inr(changeDue)}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.success,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),

          // Cash Received Input with consistent theme border and radius
          TextField(
            controller: _receivedController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: AppTypography.mono.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimaryFor(context),
            ),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: AppColors.surfaceFor(context),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              prefixText: '₹ ',
              prefixStyle: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: AppColors.textSecondaryFor(context),
              ),
              hintText: Money.plain(totalAmount),
              hintStyle: TextStyle(color: AppColors.textMutedFor(context), fontSize: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                borderSide: BorderSide(color: AppColors.borderFor(context)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                borderSide: BorderSide(color: AppColors.borderFor(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          // Save + Clear side by side so both stay visible on short
          // (scaled) Windows screens.
          Row(
            children: [
              Expanded(
                child: SuccessButton(
                  label: _isSaving ? 'Saving…' : 'Save Bill',
                  shortcut: 'F8',
                  icon: AppIcons.checkCircle,
                  expand: true,
                  onPressed: _isSaving || isEmpty ? null : _saveSale,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Tooltip(
                message: 'Clear bill (Esc)',
                child: DangerButton(
                  label: 'Esc',
                  icon: AppIcons.close,
                  outline: true,
                  onPressed: isEmpty ? null : _clearBill,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _methodTile({
    required String label,
    required AppIconData icon,
    required PaymentMethod method,
    required bool selected,
  }) {
    return HoverTap(
      onTap: () => ref.read(paymentMethodProvider.notifier).state = method,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primarySoftFor(context)
              : AppColors.surfaceFor(context),
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.borderFor(context),
            width: selected ? 1.5 : 1.0,
          ),
        ),
        child: Column(
          children: [
            AppIcon(
              icon,
              size: 18,
              color: selected ? AppColors.primary : AppColors.textSecondaryFor(context),
              active: selected,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTypography.bodyMuted.copyWith(
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                fontSize: 11.5,
                color: selected ? AppColors.primary : AppColors.textSecondaryFor(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
