import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/format/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../../../../shared/widgets/inputs/segmented_tabs.dart';
import '../../domain/sale_line_item.dart';
import '../cart_controller.dart';

/// 12 → "12", 7.5 → "7.5", 3.3333 → "3.33".
String discountText(double percent) =>
    percent.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

/// Edits the discount of one bill line ([index], with its [item]) or, without
/// them, of the whole bill.
class DiscountDialog extends ConsumerStatefulWidget {
  const DiscountDialog({super.key, this.index, this.item});
  final int? index;
  final SaleLineItem? item;

  @override
  ConsumerState<DiscountDialog> createState() => _DiscountDialogState();
}

class _DiscountDialogState extends ConsumerState<DiscountDialog> {
  late bool _percent;
  late final TextEditingController _value;
  String? _error;

  @override
  void initState() {
    super.initState();
    final bill = widget.item == null ? ref.read(cartControllerProvider).billDiscount : null;
    _percent = bill?.isPercent ?? true;
    final now = widget.item?.discountPercent ?? bill?.value ?? 0;
    _value = TextEditingController(text: now == 0 ? '' : discountText(now));
    _value.selection = TextSelection(baseOffset: 0, extentOffset: _value.text.length);
  }

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  void _apply() {
    final text = _value.text.trim().replaceAll(',', '');
    final v = text.isEmpty ? 0.0 : double.tryParse(text);
    if (v == null) return setState(() => _error = 'Enter a number.');
    final cart = ref.read(cartControllerProvider.notifier);
    final item = widget.item;
    if (item == null) {
      final problem = cart.setBillDiscount(v == 0 ? null : BillDiscount(value: v, isPercent: _percent));
      if (problem != null) return setState(() => _error = problem);
    } else {
      final percent = _percent ? v : (item.grossValue == 0 ? 0.0 : v * 100 / item.grossValue);
      if (!percent.isFinite || percent < 0) return setState(() => _error = 'A discount can\'t be negative.');
      if (percent > 100) return setState(() => _error = 'The discount is more than the item\'s price.');
      cart.updateLineItem(widget.index!, discountPercent: percent);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final billGross = ref.watch(cartControllerProvider.select((s) => s.grossValue));
    final double gross = item?.grossValue ?? billGross;
    return AlertDialog(
      title: Text(item == null ? 'Discount on this bill' : 'Discount on ${item.material}'),
      content: SizedBox(
        width: 340,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SegmentedTabs<bool>(
              values: const [true, false],
              label: (p) => p ? 'Percent %' : 'Amount ₹',
              selected: _percent,
              onChanged: (p) => setState(() => _percent = p),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              label: _percent ? 'Discount %' : 'Discount ₹',
              hint: '0',
              controller: _value,
              autofocus: true,
              onSubmitted: (_) => _apply(),
            ),
            const SizedBox(height: 8),
            Text(
              item == null
                  ? 'Taken off ${Money.inr(gross)} before tax, shared over all items. '
                      'Leave empty to go back to each item\'s usual discount.'
                  : 'Taken off ${Money.inr(gross)} before tax.',
              style: AppTypography.captionFor(context),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: AppTypography.bodyFor(context).copyWith(color: AppColors.danger)),
            ],
          ],
        ),
      ),
      actions: [
        SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(context).pop()),
        PrimaryButton(label: 'Apply', onPressed: _apply),
      ],
    );
  }
}
