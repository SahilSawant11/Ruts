import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/app_user.dart';
import '../../../core/auth/auth_controller.dart';
import '../../../core/clock.dart';
import '../../../core/format/money.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/export/export_excel_button.dart';
import '../../../shared/widgets/buttons/named_buttons.dart';
import '../../../shared/widgets/inputs/app_dropdown.dart';
import '../../../shared/widgets/inputs/app_text_field.dart';
import '../../../shared/widgets/inputs/material_picker.dart';
import '../../../shared/widgets/inputs/segmented_tabs.dart';
import '../../../shared/widgets/layout/app_card.dart';
import '../../masters/data/masters_providers.dart';
import '../../masters/data/models/supplier_dto.dart';
import '../../reports/data/table_reports.dart';
import '../../reports/presentation/widgets/table_report_view.dart';
import '../../sales/data/models/material_dto.dart';
import '../data/accounts_providers.dart';
import '../data/accounts_repository.dart';
import '../data/cash_sheet_exporter.dart';
import '../../../shared/widgets/hover/hover.dart';

enum _Tab {
  cash('Daily Cash'),
  payments('Payments'),
  breakage('Breakage'),
  suppliers('Supplier Ledger');

  const _Tab(this.label);
  final String label;
}

final _tabProvider = StateProvider<_Tab>((ref) => _Tab.cash);

/// Cash & Expenses: the day's cash drawer, money paid out, broken bottles
/// and what is owed to suppliers.
class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentUserProvider.select((u) => u?.role)) ?? UserRole.cashier;
    final tabs = [
      _Tab.cash,
      _Tab.payments,
      _Tab.breakage,
      if (role != UserRole.cashier) _Tab.suppliers,
    ];
    final picked = ref.watch(_tabProvider);
    final tab = tabs.contains(picked) ? picked : tabs.first;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              SegmentedTabs<_Tab>(
                values: tabs,
                label: (t) => t.label,
                selected: tab,
                onChanged: (t) => ref.read(_tabProvider.notifier).state = t,
              ),
              if (tab != _Tab.suppliers) const _DayPicker(),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          switch (tab) {
            _Tab.cash => const _CashTab(),
            _Tab.payments => const _PaymentsTab(),
            _Tab.breakage => const _BreakageTab(),
            _Tab.suppliers => const _SupplierTab(),
          },
        ],
      ),
    );
  }
}

void _snack(BuildContext context, String message, {bool error = false}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(message, style: const TextStyle(color: Colors.white)),
    backgroundColor: error ? AppColors.danger : AppColors.success,
  ));
}

double? _amount(TextEditingController c) => double.tryParse(c.text.trim().replaceAll(',', '').replaceAll('₹', ''));

/// Form on the left, list on the right; stacked when narrow.
class _TwoPane extends StatelessWidget {
  const _TwoPane({required this.form, required this.list});
  final Widget form;
  final Widget list;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        if (box.maxWidth < 820) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [form, const SizedBox(height: AppSpacing.md), list],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 360, child: form),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: list),
          ],
        );
      });
}

class _DayPicker extends ConsumerWidget {
  const _DayPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = accountsDay(ref.watch(accountsDayProvider));
    final today = dayOf(AppClock.now());
    void set(DateTime d) =>
        ref.read(accountsDayProvider.notifier).state = d.isBefore(today) ? d : null;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      IconButton(
        tooltip: 'Previous day',
        icon: const AppIcon(AppIcons.chevronLeft, size: 18),
        onPressed: () => set(DateTime(day.year, day.month, day.day - 1)),
      ),
      SecondaryButton(
        label: day == today ? 'Today · ${reportDate(day)}' : reportDate(day),
        icon: AppIcons.calendar,
        dense: true,
        onPressed: () async {
          final d = await showDatePicker(
              context: context, initialDate: day, firstDate: DateTime(2020), lastDate: today);
          if (d != null) set(d);
        },
      ),
      IconButton(
        tooltip: 'Next day',
        icon: const AppIcon(AppIcons.chevronRight, size: 18),
        onPressed: day.isBefore(today) ? () => set(nextDay(day)) : null,
      ),
    ]);
  }
}

// ── Daily cash ────────────────────────────────────────────────────────

class _CashTab extends ConsumerStatefulWidget {
  const _CashTab();
  @override
  ConsumerState<_CashTab> createState() => _CashTabState();
}

class _CashTabState extends ConsumerState<_CashTab> {
  final _counted = TextEditingController();
  final _note = TextEditingController();
  NoteCount _notes = const {};

  /// Gives the note boxes a fresh start for another day or after closing.
  int _round = 0;

  void _clear() => setState(() {
        _counted.clear();
        _note.clear();
        _notes = const {};
        _round++;
      });

  @override
  void dispose() {
    _counted.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function(AccountsRepository) action, String done) async {
    try {
      await action(ref.read(accountsRepositoryProvider));
      if (!mounted) return;
      refreshAccounts(ref);
      _snack(context, done);
    } catch (e) {
      if (mounted) _snack(context, '$e', error: true);
    }
  }

  Future<void> _editOpening(CashDayReport r) async {
    final result = await showDialog<({double amount, NoteCount notes})>(
      context: context,
      builder: (_) => _OpeningDialog(amount: r.openingIsSuggested ? 0 : r.openingCash, notes: r.openingNotes),
    );
    if (result == null) return;
    await _run((a) => a.setOpeningCash(r.day, result.amount, notes: result.notes), 'Opening cash saved.');
  }

  Future<void> _close(CashDayReport r) async {
    final v = _amount(_counted);
    if (v == null) return _snack(context, 'Enter the cash counted in the drawer.', error: true);
    await _run(
      (a) async {
        await a.closeCashDay(r.day, v,
            notes: _notes, note: _note.text, by: ref.read(currentUserProvider)?.displayName);
        if (mounted) _clear();
      },
      'Cash closed for ${reportDate(r.day)}.',
    );
  }

  @override
  Widget build(BuildContext context) {
    // A figure typed for one day must not close another.
    ref.listen(accountsDayProvider, (_, __) => _clear());
    final canReopen = (ref.watch(currentUserProvider)?.role ?? UserRole.cashier) != UserRole.cashier;
    return ref.watch(cashDayProvider).when(
          skipLoadingOnReload: true,
          loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          error: (e, _) => Text('Could not load the cash report: $e'),
          data: (r) {
            final f = r.flow;
            final diff = r.difference;
            final left = AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    icon: AppIcons.wallet,
                    title: r.isClosed ? 'Day closed' : 'Close the day',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('Cash that should be in the drawer', style: AppTypography.bodyMutedFor(context)),
                  Text(Money.inr(r.expectedCash), style: AppTypography.h2For(context).copyWith(fontSize: 26)),
                  const SizedBox(height: AppSpacing.md),
                  if (r.isClosed) ...[
                    for (final v in cashNotes)
                      if ((r.countedNotes[v] ?? 0) > 0) _Line('₹$v × ${r.countedNotes[v]}', v * r.countedNotes[v]! * 1.0),
                    _Line('Counted', r.countedCash!, bold: true),
                    _Line(diff == 0 ? 'Matches' : diff! < 0 ? 'Short' : 'Extra', diff!.abs(),
                        color: diff == 0 ? AppColors.success : AppColors.danger, bold: true),
                    if (r.note != null) Text(r.note!, style: AppTypography.bodyMutedFor(context)),
                    if (r.closedBy != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('Closed by ${r.closedBy}', style: AppTypography.captionFor(context)),
                      ),
                    if (canReopen) ...[
                      const SizedBox(height: AppSpacing.md),
                      SecondaryButton(
                        label: 'Reopen',
                        icon: AppIcons.lockOpen,
                        onPressed: () => _run((a) => a.reopenCashDay(r.day), 'Day reopened.'),
                      ),
                    ],
                  ] else ...[
                    NoteCounter(
                      key: ValueKey(_round),
                      onChanged: (n) => setState(() {
                        _notes = n;
                        _counted.text = n.isEmpty ? '' : Money.editable(notesTotal(n));
                      }),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      label: 'Cash counted *',
                      hint: 'Adds up from the notes, or type the total',
                      controller: _counted,
                      // A typed total replaces the note count.
                      onChanged: (_) => setState(() {
                        if (_notes.isNotEmpty) _round++;
                        _notes = const {};
                      }),
                    ),
                    if (_amount(_counted) case final v?) ...[
                      const SizedBox(height: 8),
                      () {
                        final d = paise(v - r.expectedCash);
                        return Text(
                          d == 0 ? 'Matches' : '${Money.inr(d.abs())} ${d < 0 ? 'short' : 'extra'}',
                          style: AppTypography.bodyFor(context).copyWith(
                              fontWeight: FontWeight.w700, color: d == 0 ? AppColors.success : AppColors.danger),
                        );
                      }(),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(label: 'Note', hint: 'e.g. ₹50 given as change', controller: _note),
                    const SizedBox(height: AppSpacing.md),
                    PrimaryButton(label: 'Close day', icon: AppIcons.checkCircle, onPressed: () => _close(r)),
                  ],
                ],
              ),
            );
            final right = AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    icon: AppIcons.cash,
                    title: 'Cash in and out',
                    trailing: ExportExcelButton(
                      onExport: () async => const CashSheetExporter().export(
                        r,
                        await ref.read(accountsRepositoryProvider).payments(r.day, r.day),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (!r.openingIsKnown && !r.isClosed)
                    Row(children: [
                      Expanded(
                          child: Text('Opening cash: not set yet',
                              style: AppTypography.bodyFor(context)
                                  .copyWith(color: AppColors.warning, fontWeight: FontWeight.w700))),
                      SecondaryButton(label: 'Enter', dense: true, onPressed: () => _editOpening(r)),
                    ])
                  else
                  Row(children: [
                    Expanded(
                      child: _Line(
                          r.openingIsSuggested ? 'Opening cash (carried over)' : 'Opening cash', r.openingCash),
                    ),
                    if (!r.isClosed)
                      IconButton(
                        tooltip: 'Change opening cash',
                        icon: const AppIcon(AppIcons.edit, size: 16),
                        onPressed: () => _editOpening(r),
                      ),
                  ]),
                  _Line('Cash sales', f.cashSales, sign: '+'),
                  _Line('Returned to customers', f.cashRefunds, sign: '−'),
                  _Line('Purchases paid in cash', f.cashPurchases, sign: '−'),
                  if (f.cashPurchaseRefunds != 0) _Line('Refunds from suppliers', f.cashPurchaseRefunds, sign: '+'),
                  _Line('Expenses and payments in cash', f.cashPayments, sign: '−'),
                  const Divider(height: 24),
                  _Line('Closing cash expected', r.expectedCash, bold: true),
                  const SizedBox(height: AppSpacing.lg),
                  const SectionHeader(icon: AppIcons.receipt, title: 'Sales of the day'),
                  const SizedBox(height: AppSpacing.sm),
                  for (final mode in {'Cash', 'Card', 'UPI', ...r.salesByMode.keys})
                    _Line(mode, r.salesByMode[mode] ?? 0),
                  const Divider(height: 24),
                  _Line('Total sales', r.totalSales, bold: true),
                  for (final e in r.refundsByMode.entries)
                    if (e.key != 'Cash') _Line('Returned (${e.key} bills)', e.value, sign: '−'),
                  _Line('Discounts given', r.discountGiven),
                  const Divider(height: 24),
                  _Line('In hand (cash + card + UPI)', r.inHand, bold: true),
                ],
              ),
            );
            return _TwoPane(form: left, list: right);
          },
        );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.sign = '', this.bold = false, this.color});
  final String label;
  final double value;
  final String sign;
  final bool bold;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(children: [
          Expanded(
            child: Text(label,
                style: AppTypography.bodyFor(context).copyWith(fontWeight: bold ? FontWeight.w700 : null, color: color)),
          ),
          const SizedBox(width: 8),
          Text('${value == 0 || sign.isEmpty ? '' : '$sign '}${Money.inr(value)}',
              style: AppTypography.mono.copyWith(
                fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                color: color ?? AppColors.textPrimaryFor(context),
              )),
        ]),
      );
}

/// How many of each note: the total adds up as they are typed.
class NoteCounter extends StatefulWidget {
  const NoteCounter({super.key, this.initial = const {}, required this.onChanged});
  final NoteCount initial;
  final ValueChanged<NoteCount> onChanged;

  @override
  State<NoteCounter> createState() => _NoteCounterState();
}

class _NoteCounterState extends State<NoteCounter> {
  late final _boxes = {
    for (final v in cashNotes) v: TextEditingController(text: widget.initial[v]?.toString() ?? ''),
  };

  @override
  void dispose() {
    for (final c in _boxes.values) {
      c.dispose();
    }
    super.dispose();
  }

  int _count(int v) => int.tryParse(_boxes[v]!.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    final mono = AppTypography.mono.copyWith(fontSize: 12.5, color: AppColors.textPrimaryFor(context));
    OutlineInputBorder border(Color c) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: c));
    return Column(children: [
      for (final v in cashNotes)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(children: [
            Expanded(flex: 2, child: Text('₹$v', style: mono.copyWith(fontWeight: FontWeight.w700))),
            Text('×', style: AppTypography.bodyMutedFor(context)),
            const SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: Semantics(
                label: 'How many ₹$v',
                child: TextField(
                  key: ValueKey('note-$v'),
                  controller: _boxes[v],
                  textAlign: TextAlign.end,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
                  style: mono,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: '0',
                    hintStyle: mono.copyWith(color: AppColors.textMutedFor(context)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    enabledBorder: border(AppColors.borderFor(context)),
                    focusedBorder: border(AppColors.primary),
                  ),
                  onChanged: (_) => setState(() => widget.onChanged({
                        for (final n in cashNotes)
                          if (_count(n) > 0) n: _count(n),
                      })),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Text(
                _count(v) == 0 ? '' : Money.inr(v * _count(v) * 1.0),
                textAlign: TextAlign.end,
                maxLines: 1,
                style: mono,
              ),
            ),
          ]),
        ),
    ]);
  }
}

class _OpeningDialog extends StatefulWidget {
  const _OpeningDialog({required this.amount, required this.notes});
  final double amount;
  final NoteCount notes;
  @override
  State<_OpeningDialog> createState() => _OpeningDialogState();
}

class _OpeningDialogState extends State<_OpeningDialog> {
  late final _c = TextEditingController(text: widget.amount == 0 ? '' : Money.editable(widget.amount));
  late NoteCount _notes = widget.notes;
  int _round = 0;
  String? _error;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _save() {
    final v = _amount(_c);
    if (v == null) return setState(() => _error = 'Enter the opening cash.');
    Navigator.of(context).pop((amount: v, notes: _notes));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Opening cash'),
        content: SizedBox(
          width: 340,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NoteCounter(
                  key: ValueKey(_round),
                  initial: _notes,
                  onChanged: (n) {
                    _notes = n;
                    _c.text = n.isEmpty ? '' : Money.editable(notesTotal(n));
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  label: 'Total',
                  hint: 'Adds up from the notes, or type it',
                  controller: _c,
                  onChanged: (_) => setState(() {
                    if (_notes.isNotEmpty) _round++;
                    _notes = const {};
                  }),
                  onSubmitted: (_) => _save(),
                ),
                if (_error != null) Text(_error!, style: AppTypography.body.copyWith(color: AppColors.danger)),
              ],
            ),
          ),
        ),
        actions: [
          SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(context).pop()),
          PrimaryButton(label: 'Save', onPressed: _save),
        ],
      );
}

// ── Payments ──────────────────────────────────────────────────────────

class _PaymentsTab extends ConsumerStatefulWidget {
  const _PaymentsTab();
  @override
  ConsumerState<_PaymentsTab> createState() => _PaymentsTabState();
}

class _PaymentsTabState extends ConsumerState<_PaymentsTab> {
  final _to = TextEditingController();
  final _amountC = TextEditingController();
  final _note = TextEditingController();
  String _kind = PaymentKind.expense;
  String _mode = paymentModes.first;
  String? _supplierId;
  bool _busy = false;

  @override
  void dispose() {
    _to.dispose();
    _amountC.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    final v = _amount(_amountC);
    if (v == null) return _snack(context, 'Enter the amount paid.', error: true);
    _busy = true;
    try {
      await ref.read(accountsRepositoryProvider).addPayment(
            kind: _kind,
            amount: v,
            payMode: _mode,
            on: accountsDay(ref.read(accountsDayProvider)),
            supplierId: _supplierId,
            paidTo: _to.text,
            note: _note.text,
            by: ref.read(currentUserProvider)?.displayName,
          );
      if (!mounted) return;
      refreshAccounts(ref);
      setState(() {
        _to.clear();
        _amountC.clear();
        _note.clear();
      });
      _snack(context, 'Payment of ${Money.inr(v)} saved.');
    } catch (e) {
      if (mounted) _snack(context, '$e', error: true);
    } finally {
      _busy = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final canDelete = (ref.watch(currentUserProvider)?.role ?? UserRole.cashier) != UserRole.cashier;
    final suppliers = ref.watch(suppliersListProvider).valueOrNull ?? const <SupplierDto>[];
    final form = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(icon: AppIcons.rupee, title: 'New payment'),
          const SizedBox(height: AppSpacing.md),
          AppDropdown<String>(
            label: 'Type',
            items: PaymentKind.all,
            itemLabel: (k) => switch (k) {
              PaymentKind.expense => 'Daily expense',
              PaymentKind.wages => 'Labour / wages',
              PaymentKind.supplier => 'Supplier payment',
              _ => 'Other',
            },
            value: _kind,
            onChanged: (v) => setState(() => _kind = v ?? _kind),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (_kind == PaymentKind.supplier)
            AppDropdown<String>(
              label: 'Supplier *',
              hint: 'Pick a supplier',
              items: [for (final s in suppliers) s.id],
              itemLabel: (id) => suppliers.firstWhere((s) => s.id == id).name,
              value: suppliers.any((s) => s.id == _supplierId) ? _supplierId : null,
              onChanged: (v) => setState(() => _supplierId = v),
            )
          else
            AppTextField(label: 'Paid to', hint: 'e.g. Ramesh, electricity bill', controller: _to),
          const SizedBox(height: AppSpacing.sm),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: AppTextField(
                  label: 'Amount *', hint: '0.00', controller: _amountC, onSubmitted: (_) => _save()),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppDropdown<String>(
                label: 'Paid by',
                items: paymentModes,
                itemLabel: (m) => m,
                value: _mode,
                onChanged: (v) => setState(() => _mode = v ?? _mode),
              ),
            ),
          ]),
          const SizedBox(height: AppSpacing.sm),
          AppTextField(label: 'Note', controller: _note, onSubmitted: (_) => _save()),
          const SizedBox(height: AppSpacing.md),
          PrimaryButton(label: 'Save payment', icon: AppIcons.check, onPressed: _save),
        ],
      ),
    );

    final list = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: ref.watch(dayPaymentsProvider).when(
            skipLoadingOnReload: true,
            loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            error: (e, _) => Text('Could not load payments: $e'),
            data: (rows) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  title: 'Paid on this day',
                  trailing: Text(Money.inr(rows.fold(0.0, (s, p) => s + p.amount)),
                      style: AppTypography.mono.copyWith(fontWeight: FontWeight.w800, color: AppColors.textPrimaryFor(context))),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (rows.isEmpty)
                  Text('No payments yet.', style: AppTypography.bodyMutedFor(context)),
                for (final p in rows)
                  _EntryRow(
                    title: p.paidTo.isEmpty ? (p.note ?? p.kind) : p.paidTo,
                    subtitle: [
                      p.kind,
                      p.payMode,
                      if (p.paidTo.isNotEmpty && p.note != null) p.note!,
                      if (p.recordedBy != null) 'by ${p.recordedBy}',
                    ].join(' · '),
                    value: Money.inr(p.amount),
                    onDelete: canDelete
                        ? () => _confirmDelete(
                              context,
                              'Delete this payment of ${Money.inr(p.amount)}?',
                              () => ref.read(accountsRepositoryProvider).deletePayment(p.id),
                              () => refreshAccounts(ref),
                            )
                        : null,
                  ),
              ],
            ),
          ),
    );
    return _TwoPane(form: form, list: list);
  }
}

Future<void> _confirmDelete(
    BuildContext context, String question, Future<void> Function() delete, VoidCallback after) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(question),
      actions: [
        SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(ctx).pop(false)),
        DangerButton(label: 'Delete', onPressed: () => Navigator.of(ctx).pop(true)),
      ],
    ),
  );
  if (ok != true) return;
  try {
    await delete();
    if (!context.mounted) return;
    after();
  } catch (e) {
    if (context.mounted) _snack(context, '$e', error: true);
  }
}

class _EntryRow extends StatelessWidget {
  const _EntryRow({required this.title, required this.subtitle, required this.value, this.onDelete});
  final String title;
  final String subtitle;
  final String value;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(border: Border(top: BorderSide(color: AppColors.borderFor(context)))),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyFor(context).copyWith(fontWeight: FontWeight.w600)),
              Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTypography.captionFor(context)),
            ]),
          ),
          const SizedBox(width: 8),
          Text(value,
              style: AppTypography.mono
                  .copyWith(fontWeight: FontWeight.w700, color: AppColors.textPrimaryFor(context))),
          if (onDelete != null)
            IconButton(tooltip: 'Delete', icon: const AppIcon(AppIcons.delete, size: 16), onPressed: onDelete),
        ]),
      );
}

// ── Breakage ──────────────────────────────────────────────────────────

class _BreakageTab extends ConsumerStatefulWidget {
  const _BreakageTab();
  @override
  ConsumerState<_BreakageTab> createState() => _BreakageTabState();
}

class _BreakageTabState extends ConsumerState<_BreakageTab> {
  final _qty = TextEditingController(text: '1');
  final _note = TextEditingController();
  MaterialDto? _item;
  int _round = 0;
  bool _busy = false;

  @override
  void dispose() {
    _qty.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    final item = _item;
    if (item == null) return _snack(context, 'Pick the item that broke.', error: true);
    final qty = int.tryParse(_qty.text.trim());
    if (qty == null) return _snack(context, 'Enter how many bottles broke.', error: true);
    _busy = true;
    try {
      await ref.read(accountsRepositoryProvider).addBreakage(
          materialId: item.id, qty: qty, note: _note.text, by: ref.read(currentUserProvider)?.displayName);
      if (!mounted) return;
      refreshAccounts(ref);
      setState(() {
        _item = null;
        _round++;
        _qty.text = '1';
        _note.clear();
      });
      _snack(context, '$qty × ${item.name} taken off stock.');
    } catch (e) {
      if (mounted) _snack(context, '$e', error: true);
    } finally {
      _busy = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isToday = ref.watch(accountsDayProvider) == null;
    final form = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(icon: AppIcons.liquorBottle, title: 'Record breakage'),
          const SizedBox(height: AppSpacing.md),
          if (!isToday)
            Text('Breakage is recorded on the day it is entered, so past registers never change. Go to today to add one.',
                style: AppTypography.bodyMutedFor(context))
          else ...[
            MaterialPicker(key: ValueKey(_round), onSelected: (m) => setState(() => _item = m)),
            if (_item != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text('${_item!.stockQty} in stock', style: AppTypography.captionFor(context)),
              ),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(label: 'Bottles *', controller: _qty, selectAllOnFocus: true, onSubmitted: (_) => _save()),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(label: 'Note', hint: 'e.g. fell while loading', controller: _note, onSubmitted: (_) => _save()),
            const SizedBox(height: AppSpacing.md),
            PrimaryButton(label: 'Save breakage', icon: AppIcons.check, onPressed: _save),
          ],
        ],
      ),
    );
    final list = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: ref.watch(dayBreakageProvider).when(
            skipLoadingOnReload: true,
            loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            error: (e, _) => Text('Could not load breakage: $e'),
            data: (rows) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(title: 'Broken on this day', subtitle: '${rows.fold(0, (s, b) => s + b.quantity)} bottles'),
                const SizedBox(height: AppSpacing.sm),
                if (rows.isEmpty) Text('Nothing broken.', style: AppTypography.bodyMutedFor(context)),
                for (final b in rows)
                  _EntryRow(
                    title: '${b.materialName} · ${b.packing}',
                    subtitle: [if (b.note != null) b.note!, if (b.recordedBy != null) 'by ${b.recordedBy}'].join(' · '),
                    value: '${b.quantity}',
                    onDelete: isToday
                        ? () => _confirmDelete(
                              context,
                              'Remove this entry and put ${b.quantity} back in stock?',
                              () => ref.read(accountsRepositoryProvider).deleteBreakage(b.id),
                              () => refreshAccounts(ref),
                            )
                        : null,
                  ),
              ],
            ),
          ),
    );
    return _TwoPane(form: form, list: list);
  }
}

// ── Supplier ledger ───────────────────────────────────────────────────

class _SupplierTab extends ConsumerStatefulWidget {
  const _SupplierTab();
  @override
  ConsumerState<_SupplierTab> createState() => _SupplierTabState();
}

class _SupplierTabState extends ConsumerState<_SupplierTab> {
  String? _picked;
  DateTimeRange? _range;

  @override
  Widget build(BuildContext context) {
    final now = dayOf(AppClock.now());
    // From the start of the financial year.
    final range = _range ??
        DateTimeRange(start: DateTime(now.month >= 4 ? now.year : now.year - 1, 4), end: now);
    return ref.watch(supplierBalancesProvider).when(
          skipLoadingOnReload: true,
          loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          error: (e, _) => Text('Could not load suppliers: $e'),
          data: (balances) {
            if (balances.isEmpty) {
              return AppCard(
                  child: Text('Add a supplier in Supplier Master first.', style: AppTypography.bodyMutedFor(context)));
            }
            final current = balances.where((b) => b.supplierId == _picked).firstOrNull ?? balances.first;
            final list = AppCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    title: 'Owed to suppliers',
                    trailing: Text(Money.inr(balances.fold(0.0, (s, b) => s + b.balance)),
                        style: AppTypography.mono
                            .copyWith(fontWeight: FontWeight.w800, color: AppColors.textPrimaryFor(context))),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (final b in balances)
                    Material(
                      color: b.supplierId == current.supplierId ? AppColors.primarySoftFor(context) : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      child: HoverTap(
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        onTap: () => setState(() => _picked = b.supplierId),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                          child: Row(children: [
                            Expanded(
                              child: Text(b.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.bodyFor(context).copyWith(fontWeight: FontWeight.w600)),
                            ),
                            const SizedBox(width: 8),
                            Text(Money.inr(b.balance),
                                style: AppTypography.mono.copyWith(color: AppColors.textPrimaryFor(context))),
                          ]),
                        ),
                      ),
                    ),
                ],
              ),
            );
            final entries =
                ref.watch(supplierLedgerProvider((supplierId: current.supplierId, range: range))).valueOrNull;
            final ledger = AppCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    title: current.name,
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      SecondaryButton(
                        label: '${reportDate(range.start)} – ${reportDate(range.end)}',
                        icon: AppIcons.calendar,
                        dense: true,
                        onPressed: () async {
                          final r = await showDateRangePicker(
                              context: context, initialDateRange: range, firstDate: DateTime(2020), lastDate: now);
                          if (r != null) setState(() => _range = r);
                        },
                      ),
                      ExportExcelButton(
                        onExport: () async => supplierLedgerTable(
                          current.name,
                          await ref.read(accountsRepositoryProvider).supplierLedger(
                              current.supplierId, range.start, range.end),
                        ).export('supplier_ledger_${_safe(current.name)}', range.start, range.end),
                      ),
                    ]),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (entries == null)
                    const Center(child: CircularProgressIndicator(strokeWidth: 2))
                  else
                    ReportGrid(
                      report: supplierLedgerTable(current.name, entries),
                    ),
                ],
              ),
            );
            return _TwoPane(form: list, list: ledger);
          },
        );
  }

  static String _safe(String name) => name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
}
