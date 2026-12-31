import '../../data/purchase_bills_export.dart';
import '../../../../shared/export/export_excel_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/auth/auth_controller.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/badges/status_chip.dart';
import '../../../../shared/widgets/badges/tag_pill.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../../dashboard/data/dashboard_providers.dart';
import '../../../inventory/data/inventory_providers.dart';
import '../../../masters/data/masters_providers.dart';
import '../../data/models/purchase_return_models.dart';
import '../../data/purchase_providers.dart';
import '../../../../core/format/money.dart';
import '../../../reports/data/report_refresh.dart';
import '../../../../shared/widgets/hover/hover.dart';

class PurchaseReturnScreen extends ConsumerStatefulWidget {
  const PurchaseReturnScreen({super.key});

  @override
  ConsumerState<PurchaseReturnScreen> createState() => _PurchaseReturnScreenState();
}

class _PurchaseReturnScreenState extends ConsumerState<PurchaseReturnScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  DateTime? _selectedDate;
  bool _isProcessing = false;
  Set<int> _selectedLineNumbers = {};
  Map<int, int> _returnQuantities = {};
  String? _lastSelectedBillId;

  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  String _formatDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}-${_months[d.month - 1]}-${d.year}';
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: AppColors.isDark(context) ? Brightness.dark : Brightness.light,
              surface: AppColors.surfaceFor(context),
            ),
            datePickerTheme: DatePickerThemeData(
              backgroundColor: AppColors.surfaceFor(context),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked == null) return;
    setState(() => _selectedDate = picked);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String val) {
    setState(() {
      _searchQuery = val.trim();
    });
  }

  Future<void> _processReturn(PurchaseBillDetailDto bill) async {
    if (_selectedLineNumbers.isEmpty) return;

    final selectedItems = bill.lineItems.where((li) => _selectedLineNumbers.contains(li.lineNumber)).toList();
    final isFullReturn = selectedItems.length == bill.lineItems.length &&
        selectedItems.every((i) => (_returnQuantities[i.lineNumber] ?? i.qty) == i.qty);

    final totalItemAmount = selectedItems.fold<double>(
      0.0,
      (sum, i) => sum + ((_returnQuantities[i.lineNumber] ?? i.qty) * i.rate),
    );
    final totalQty = selectedItems.fold<int>(
      0,
      (sum, i) => sum + (_returnQuantities[i.lineNumber] ?? i.qty),
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceFor(ctx),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.xs),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const AppIcon(AppIcons.delete, color: AppColors.danger, size: 24),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              isFullReturn ? 'Confirm Purchase Return' : 'Confirm Partial Return',
              style: AppTypography.h2.copyWith(color: AppColors.textPrimaryFor(ctx)),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isFullReturn
                  ? 'Are you sure you want to return purchase bill from ${bill.supplierName}?'
                  : 'Are you sure you want to return $totalQty bottle(s) across ${selectedItems.length} selected item(s) from ${bill.supplierName}?',
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimaryFor(ctx),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              isFullReturn
                  ? 'Bill No: ${bill.billNo ?? bill.challanNo ?? 'N/A'} · Net Amount: ${Money.inr(bill.netAmount)}'
                  : 'Bill No: ${bill.billNo ?? bill.challanNo ?? 'N/A'} · Selected Return Amount: ${Money.inr(totalItemAmount)}',
              style: AppTypography.body.copyWith(color: AppColors.danger, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.isDark(ctx)
                    ? AppColors.surfaceAltFor(ctx)
                    : AppColors.surfaceFor(ctx),
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: AppColors.borderFor(ctx)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppIcon(AppIcons.checkCircle, size: 16, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          isFullReturn
                              ? 'Soft-deletes the purchase bill record'
                              : 'Adjusts item quantities and amounts on the purchase bill',
                          style: AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(ctx)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const AppIcon(AppIcons.checkCircle, size: 16, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Deducts $totalQty bottle(s) from inventory stock',
                          style: AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(ctx)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancel', style: TextStyle(color: AppColors.textSecondaryFor(ctx))),
          ),
          DangerButton(
            label: 'Confirm Return',
            icon: AppIcons.purchaseReturn,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isProcessing = true);
    try {
      final quantitiesToReturn = <int, int>{};
      for (final li in selectedItems) {
        quantitiesToReturn[li.lineNumber] = _returnQuantities[li.lineNumber] ?? li.qty;
      }

      await ref.read(purchaseRepositoryProvider).returnPurchaseBill(
            bill.id,
            lineQuantities: quantitiesToReturn,
            returnedBy: ref.read(currentUserProvider)?.username,
          );

      ref.invalidate(purchaseBillsListProvider);
      ref.invalidate(inventoryListProvider);
      ref.invalidate(inventoryOverviewProvider);
      ref.invalidate(filteredInventoryOverviewProvider);
      ref.invalidate(dashboardSummaryProvider);
      ref.invalidate(dashboardSnapshotProvider);
      refreshStockReports(ref.invalidate);
      ref.invalidate(materialsListProvider);

      ref.read(selectedPurchaseBillProvider.notifier).state = null;

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isFullReturn
              ? 'Purchase Bill ${bill.billNo ?? ''} returned successfully. Stock deducted.'
              : '$totalQty bottle(s) from Purchase Bill ${bill.billNo ?? ''} returned successfully. Stock deducted.'),
          backgroundColor: AppColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to process return: $e'),
          backgroundColor: AppColors.danger,
        ),
      );
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final billsAsync = ref.watch(
      purchaseBillsListProvider(PurchaseReturnFilter(search: _searchQuery, date: _selectedDate)),
    );
    final selectedBill = ref.watch(selectedPurchaseBillProvider);

    if (selectedBill != null && _lastSelectedBillId != selectedBill.id) {
      _lastSelectedBillId = selectedBill.id;
      _selectedLineNumbers = selectedBill.lineItems.map((e) => e.lineNumber).toSet();
      _returnQuantities = {for (final e in selectedBill.lineItems) e.lineNumber: e.qty};
    } else if (selectedBill == null) {
      _lastSelectedBillId = null;
      _selectedLineNumbers = {};
      _returnQuantities = {};
    }

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 420,
            child: _buildBillsList(billsAsync, selectedBill),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _buildDetailPanel(selectedBill),
          ),
        ],
      ),
    );
  }

  Widget _buildDatePickerButton(BuildContext context) {
    final hasDate = _selectedDate != null;
    return HoverTap(
      onTap: _pickDate,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        decoration: BoxDecoration(
          color: hasDate
              ? (AppColors.isDark(context)
                  ? AppColors.primary.withValues(alpha: 0.22)
                  : AppColors.primary.withValues(alpha: 0.1))
              : AppColors.surfaceFor(context),
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: hasDate ? AppColors.primary : AppColors.borderFor(context),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(
              AppIcons.calendarMonth,
              size: 18,
              color: hasDate ? AppColors.primary : AppColors.textSecondaryFor(context),
            ),
            const SizedBox(width: 4),
            Text(
              !hasDate ? 'Date' : _formatDate(_selectedDate!),
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: hasDate ? AppColors.primary : AppColors.textPrimaryFor(context),
              ),
            ),
            if (hasDate) ...[
              const SizedBox(width: 2),
              HoverTap(
                borderRadius: BorderRadius.circular(4),
                tabStop: false,
                onTap: () => setState(() => _selectedDate = null),
                child: const AppIcon(AppIcons.close, size: 14, color: AppColors.primary),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBillsList(
    AsyncValue<List<PurchaseBillDetailDto>> billsAsync,
    PurchaseBillDetailDto? selectedBill,
  ) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: AppSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Inward Purchase Bills',
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimaryFor(context),
                    ),
                  ),
                ),
                billsAsync.maybeWhen(
                  data: (bills) => StatusChip(
                    label: '${bills.length} bills',
                    tone: StatusChipTone.neutral,
                  ),
                  orElse: () => const SizedBox.shrink(),
                ),
                const SizedBox(width: 4),
                ExportExcelButton(
                  tooltip: 'Export these bills to Excel',
                  onExport: switch (billsAsync.valueOrNull) {
                    final bills? when bills.isNotEmpty => () => PurchaseBillsExport.save(bills),
                    _ => null,
                  },
                ),
                IconButton(
                  icon: AppIcon(
                    AppIcons.refresh,
                    size: 18,
                    color: AppColors.textSecondaryFor(context),
                  ),
                  tooltip: 'Refresh',
                  onPressed: () => ref.invalidate(purchaseBillsListProvider),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  label: '',
                  hint: 'Search Bill #, Challan #, TP No, Supplier…',
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  suffix: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: AppIcon(AppIcons.close, size: 18, color: AppColors.textSecondaryFor(context)),
                          onPressed: () {
                            _searchController.clear();
                            _onSearchChanged('');
                          },
                        )
                      : AppIcon(AppIcons.search, size: 18, color: AppColors.textSecondaryFor(context)),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              _buildDatePickerButton(context),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Divider(height: 1, color: AppColors.borderFor(context)),
          Expanded(
            child: billsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              error: (err, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Text(
                    'Error loading bills: $err',
                    style: AppTypography.caption.copyWith(color: AppColors.danger),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              data: (bills) {
                if (bills.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(AppIcons.crate, size: 42, color: AppColors.textMutedFor(context)),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          _searchQuery.isEmpty ? 'No purchase bills found' : 'No bills match "$_searchQuery"',
                          style: AppTypography.bodyMuted.copyWith(color: AppColors.textSecondaryFor(context)),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  itemCount: bills.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (context, index) {
                    final bill = bills[index];
                    final isSelected = selectedBill?.id == bill.id;

                    return Material(
                      color: isSelected
                          ? (AppColors.isDark(context)
                              ? AppColors.primary.withValues(alpha: 0.2)
                              : AppColors.primary.withValues(alpha: 0.1))
                          : AppColors.surfaceFor(context),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: HoverTap(
                        onTap: () {
                          ref.read(selectedPurchaseBillProvider.notifier).state = bill;
                        },
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.borderFor(context),
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _billTitle(bill),
                                    style: AppTypography.body.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: isSelected ? AppColors.primary : AppColors.textPrimaryFor(context),
                                    ),
                                  ),
                                  Text(
                                    Money.inr(bill.netAmount),
                                    style: AppTypography.body.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimaryFor(context),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      bill.supplierName,
                                      style: AppTypography.caption.copyWith(
                                        color: AppColors.textSecondaryFor(context),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  TagPill(label: bill.payMode),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    bill.billDate.split('T').first,
                                    style: AppTypography.mono.copyWith(
                                      fontSize: 11,
                                      color: AppColors.textMutedFor(context),
                                    ),
                                  ),
                                  Text(
                                    '${bill.lineItems.length} item(s)',
                                    style: AppTypography.caption.copyWith(
                                      color: AppColors.textMutedFor(context),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailPanel(PurchaseBillDetailDto? bill) {
    if (bill == null) {
      return AppCard(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                AppIcons.purchaseReturn,
                size: 64,
                color: AppColors.textMutedFor(context),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Select a Purchase Bill to Return',
                style: AppTypography.h2.copyWith(color: AppColors.textSecondaryFor(context)),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Choose a supplier invoice from the left panel to inspect inward materials and initiate a return.',
                style: AppTypography.bodyMuted.copyWith(color: AppColors.textMutedFor(context)),
              ),
            ],
          ),
        ),
      );
    }

    final selectedItems = bill.lineItems.where((li) => _selectedLineNumbers.contains(li.lineNumber)).toList();
    final totalReturnBottles = selectedItems.fold<int>(
      0,
      (sum, i) => sum + (_returnQuantities[i.lineNumber] ?? i.qty),
    );
    final selectedItemAmount = selectedItems.fold<double>(
      0.0,
      (sum, i) => sum + ((_returnQuantities[i.lineNumber] ?? i.qty) * i.rate),
    );
    final allSelected = bill.lineItems.isNotEmpty &&
        _selectedLineNumbers.length == bill.lineItems.length &&
        selectedItems.every((i) => (_returnQuantities[i.lineNumber] ?? i.qty) == i.qty);

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceFor(context),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
              border: Border(bottom: BorderSide(color: AppColors.borderFor(context))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          bill.billNo ?? bill.challanNo ?? 'Purchase Entry',
                          style: AppTypography.h2.copyWith(color: AppColors.textPrimaryFor(context)),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        StatusChip(label: bill.status.toUpperCase(), tone: StatusChipTone.neutral),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Supplier: ${bill.supplierName} · Date: ${bill.billDate.split('T').first} · Mode: ${bill.payMode}',
                      style: AppTypography.bodyMuted.copyWith(color: AppColors.textSecondaryFor(context)),
                    ),
                    if (bill.challanNo != null || bill.tpNo != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          'Challan: ${bill.challanNo ?? '-'} · TP No: ${bill.tpNo ?? '-'}',
                          style: AppTypography.caption.copyWith(color: AppColors.textMutedFor(context)),
                        ),
                      ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      allSelected
                          ? 'Net Invoice Amount'
                          : 'Selected Return Amount ($totalReturnBottles bottles · ${selectedItems.length}/${bill.lineItems.length} items)',
                      style: AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(context)),
                    ),
                    Text(
                      Money.inr((allSelected ? bill.netAmount : selectedItemAmount)),
                      style: AppTypography.h1.copyWith(color: AppColors.primaryInk),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Itemized Table
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Purchased Materials (${bill.lineItems.length})',
                        style: AppTypography.body.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimaryFor(context),
                        ),
                      ),
                      Text(
                        '${selectedItems.length} of ${bill.lineItems.length} items selected ($totalReturnBottles bottles)',
                        style: AppTypography.caption.copyWith(
                          color: selectedItems.isEmpty ? AppColors.danger : AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.isDark(context)
                          ? AppColors.surfaceFor(context)
                          : AppColors.backgroundFor(context),
                      border: Border.all(color: AppColors.borderFor(context)),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Table(
                      columnWidths: const {
                        0: FixedColumnWidth(46),
                        1: FixedColumnWidth(34),
                        2: FlexColumnWidth(2.8),
                        3: FixedColumnWidth(90),
                        4: FixedColumnWidth(70),
                        5: FixedColumnWidth(55),
                        6: FixedColumnWidth(105),
                        7: FixedColumnWidth(75),
                        8: FixedColumnWidth(55),
                        9: FixedColumnWidth(85),
                      },
                      children: [
                        TableRow(
                          decoration: BoxDecoration(
                            color: AppColors.isDark(context)
                                ? AppColors.surfaceAltFor(context)
                                : AppColors.surfaceFor(context),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.md)),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              child: Checkbox(
                                value: allSelected ? true : (_selectedLineNumbers.isEmpty ? false : null),
                                tristate: true,
                                activeColor: AppColors.primary,
                                checkColor: Colors.white,
                                side: BorderSide(
                                  color: AppColors.borderStrongFor(context),
                                  width: 1.5,
                                ),
                                onChanged: (val) {
                                  setState(() {
                                    if (val == true || _selectedLineNumbers.length < bill.lineItems.length) {
                                      _selectedLineNumbers = bill.lineItems.map((e) => e.lineNumber).toSet();
                                      for (final e in bill.lineItems) {
                                        _returnQuantities.putIfAbsent(e.lineNumber, () => e.qty);
                                      }
                                    } else {
                                      _selectedLineNumbers.clear();
                                    }
                                  });
                                },
                              ),
                            ),
                            _th(context, '#'),
                            _th(context, 'Material'),
                            _th(context, 'Batch'),
                            _th(context, 'Pack'),
                            _th(context, 'Bill Qty'),
                            _th(context, 'Return Qty', align: TextAlign.center),
                            _th(context, 'Rate'),
                            _th(context, 'Tax %'),
                            _th(context, 'Return Amt', align: TextAlign.right),
                          ],
                        ),
                        ...bill.lineItems.map(
                          (item) {
                            final isSelected = _selectedLineNumbers.contains(item.lineNumber);
                            final currentReturnQty = _returnQuantities[item.lineNumber] ?? item.qty;
                            final lineReturnAmount = currentReturnQty * item.rate;

                            return TableRow(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? (AppColors.isDark(context)
                                        ? AppColors.primary.withValues(alpha: 0.14)
                                        : AppColors.primary.withValues(alpha: 0.05))
                                    : null,
                                border: Border(top: BorderSide(color: AppColors.borderFor(context))),
                              ),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                  child: Checkbox(
                                    value: isSelected,
                                    activeColor: AppColors.primary,
                                    checkColor: Colors.white,
                                    side: BorderSide(
                                      color: AppColors.borderStrongFor(context),
                                      width: 1.5,
                                    ),
                                    onChanged: (val) {
                                      setState(() {
                                        if (val == true) {
                                          _selectedLineNumbers.add(item.lineNumber);
                                          _returnQuantities[item.lineNumber] = item.qty;
                                        } else {
                                          _selectedLineNumbers.remove(item.lineNumber);
                                        }
                                      });
                                    },
                                  ),
                                ),
                                _td(context, item.lineNumber.toString()),
                                _td(context, item.materialName),
                                _td(context, item.batchNo, mono: true),
                                _td(context, item.packing ?? '-'),
                                _td(context, item.qty.toString(), bold: true),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                  child: isSelected
                                      ? Center(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: AppColors.surfaceFor(context),
                                              borderRadius: BorderRadius.circular(AppRadius.sm),
                                              border: Border.all(color: AppColors.borderStrongFor(context)),
                                            ),
                                            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                HoverTap(
                                                  onTap: currentReturnQty > 1
                                                      ? () => setState(() => _returnQuantities[item.lineNumber] = currentReturnQty - 1)
                                                      : null,
                                                  borderRadius: BorderRadius.circular(3),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(2),
                                                    child: AppIcon(
                                                      AppIcons.remove,
                                                      size: 14,
                                                      color: currentReturnQty > 1 ? AppColors.primary : AppColors.textMutedFor(context),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                                  child: Text(
                                                    '$currentReturnQty',
                                                    style: AppTypography.caption.copyWith(
                                                      fontWeight: FontWeight.bold,
                                                      color: AppColors.primaryInk,
                                                    ),
                                                  ),
                                                ),
                                                HoverTap(
                                                  onTap: currentReturnQty < item.qty
                                                      ? () => setState(() => _returnQuantities[item.lineNumber] = currentReturnQty + 1)
                                                      : null,
                                                  borderRadius: BorderRadius.circular(3),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(2),
                                                    child: AppIcon(
                                                      AppIcons.add,
                                                      size: 14,
                                                      color: currentReturnQty < item.qty ? AppColors.primary : AppColors.textMutedFor(context),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      : Center(
                                          child: Text(
                                            '-',
                                            style: TextStyle(color: AppColors.textMutedFor(context)),
                                          ),
                                        ),
                                ),
                                _td(context, Money.inr(item.rate)),
                                _td(context, '${item.taxPercent}%'),
                                _td(context, Money.inr((isSelected ? lineReturnAmount : item.amount)), align: TextAlign.right, bold: isSelected),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Extra charges card
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.isDark(context)
                          ? AppColors.surfaceAltFor(context)
                          : AppColors.surfaceFor(context),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.borderFor(context)),
                    ),
                    child: Wrap(
                      spacing: AppSpacing.lg,
                      runSpacing: AppSpacing.xs,
                      children: [
                        _chargeItem(context, 'Discount', '-${Money.inr(bill.discount)}'),
                        _chargeItem(context, 'VAT', Money.inr(bill.vat)),
                        _chargeItem(context, 'Other', Money.inr(bill.stamp)),
                        _chargeItem(context, 'TCS', Money.inr(bill.tcs)),
                        _chargeItem(context, 'Freight', Money.inr(bill.loadingFreight)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Action Bar
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceFor(context),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg)),
              border: Border(top: BorderSide(color: AppColors.borderFor(context))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SecondaryButton(
                  label: 'Clear Selection',
                  icon: AppIcons.close,
                  onPressed: () {
                    ref.read(selectedPurchaseBillProvider.notifier).state = null;
                  },
                ),
                DangerButton(
                  label: _isProcessing
                      ? 'Processing…'
                      : (allSelected
                          ? 'Process Full Return'
                          : 'Process Return ($totalReturnBottles bottle${totalReturnBottles == 1 ? '' : 's'})'),
                  icon: AppIcons.purchaseReturn,
                  onPressed: (_isProcessing || _selectedLineNumbers.isEmpty) ? null : () => _processReturn(bill),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chargeItem(BuildContext context, String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$label: ',
          style: AppTypography.caption.copyWith(
            color: AppColors.textSecondaryFor(context),
          ),
        ),
        Text(
          value,
          style: AppTypography.caption.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimaryFor(context),
          ),
        ),
      ],
    );
  }

  Widget _th(BuildContext context, String label, {TextAlign align = TextAlign.left}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 10),
      child: Text(
        label,
        style: AppTypography.caption.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textMutedFor(context),
        ),
        textAlign: align,
      ),
    );
  }

  Widget _td(
    BuildContext context,
    String val, {
    bool mono = false,
    bool bold = false,
    TextAlign align = TextAlign.left,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 10),
      child: Text(
        val,
        style: mono
            ? AppTypography.mono.copyWith(
                fontSize: 12,
                color: color ?? AppColors.textPrimaryFor(context),
              )
            : AppTypography.body.copyWith(
                fontSize: 13,
                fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
                color: color ?? AppColors.textPrimaryFor(context),
              ),
        textAlign: align,
      ),
    );
  }
}

/// A readable name for a purchase in the list: its bill no, else challan,
/// else TP no — never the internal id ("local-pu…" told bills apart badly).
String _billTitle(PurchaseBillDetailDto bill) {
  String? nonBlank(String? v) => (v == null || v.trim().isEmpty) ? null : v.trim();
  final billNo = nonBlank(bill.billNo), challan = nonBlank(bill.challanNo), tp = nonBlank(bill.tpNo);
  if (billNo != null) return tp == null ? 'Bill $billNo' : 'Bill $billNo · TP $tp';
  if (challan != null) return 'Challan $challan';
  if (tp != null) return 'TP $tp';
  return 'Purchase (no bill no)';
}
