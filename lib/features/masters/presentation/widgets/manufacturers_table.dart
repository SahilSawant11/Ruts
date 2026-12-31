import 'master_export_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/badges/status_chip.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/local_masters_repository.dart';
import '../../data/masters_providers.dart';
import 'bulk_select.dart';
import '../../data/models/manufacturer_dto.dart';
import '../manufacturer_browser_controller.dart';
import '../../../../shared/widgets/hover/hover.dart';

class ManufacturersTable extends ConsumerStatefulWidget {
  const ManufacturersTable({super.key, this.isSplitView = false});

  final bool isSplitView;

  @override
  ConsumerState<ManufacturersTable> createState() => _ManufacturersTableState();
}

class _ManufacturersTableState extends ConsumerState<ManufacturersTable> with BulkSelection {
  final _search = TextEditingController();
  bool _sortAscending = true;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final manufacturersAsync = ref.watch(manufacturersListProvider);
    final browser = ref.watch(manufacturerBrowserProvider);

    final cardContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top toolbar; becomes the bulk action bar while rows are selected
        if (selectedIds.isNotEmpty)
          BulkActionBar(
            count: selectedIds.length,
            busy: bulkDeleting,
            onClear: clearSelection,
            onDelete: () => deleteSelected(
              ref: ref,
              kind: MasterKind.manufacturer,
              singular: 'manufacturer',
              plural: 'manufacturers',
              listProvider: manufacturersListProvider,
            ),
          )
        else
          Row(
            children: [
              Expanded(
                child: SectionHeader(
                  title: 'Manufacturers Directory',
                  subtitle:
                      widget.isSplitView ? 'Select a brand house or producer to inspect' : 'Tap a row to load it below',
                ),
              ),
              manufacturersAsync.maybeWhen(
                data: (manufacturers) => Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: StatusChip(label: '${manufacturers.length} producers'),
                ),
                orElse: () => const SizedBox.shrink(),
              ),
              const MasterExportButton(kind: MasterExportKind.manufacturers),
              SecondaryButton(
                label: 'New',
                icon: AppIcons.add,
                dense: true,
                onPressed: () => ref.read(manufacturerBrowserProvider.notifier).startNew(),
              ),
            ],
          ),
        const SizedBox(height: AppSpacing.sm),

        // Search Input
        AppTextField(
          label: '',
          hint: 'Search manufacturer name or description…',
          controller: _search,
          suffix: const AppIcon(AppIcons.search, size: 18),
        ),
        const SizedBox(height: AppSpacing.sm),

        // Table Body
        manufacturersAsync.when(
          loading: () => const Expanded(
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          error: (error, _) => Expanded(
            child: Center(
              child: Text('Could not load manufacturers: $error', style: AppTypography.bodyMuted),
            ),
          ),
          data: (manufacturers) {
            if (manufacturers.isNotEmpty &&
                (browser.manufacturers.isEmpty || browser.manufacturers.length != manufacturers.length)) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                ref.read(manufacturerBrowserProvider.notifier).syncList(manufacturers);
              });
            }

            final query = _search.text.trim().toLowerCase();
            var filtered = query.isEmpty
                ? manufacturers
                : manufacturers.where((manufacturer) {
                    return manufacturer.name.toLowerCase().contains(query) ||
                        (manufacturer.description ?? '').toLowerCase().contains(query);
                  }).toList();

            filtered.sort((a, b) {
              final cmp = a.name.toLowerCase().compareTo(b.name.toLowerCase());
              return _sortAscending ? cmp : -cmp;
            });

            final visibleIds = [for (final x in filtered) x.name];
            final head = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                _headerRow(context, visibleIds),
                Divider(height: 1, color: AppColors.borderFor(context)),
              ],
            );

            if (filtered.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppIcon(AppIcons.searchOff, size: 36, color: AppColors.textMutedFor(context)),
                      const SizedBox(height: 8),
                      Text('No manufacturers match "$query".', style: AppTypography.bodyMuted),
                    ],
                  ),
                ),
              );
            }

            final listWidget = ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => Divider(
                height: 1,
                thickness: 0.5,
                color: AppColors.borderFor(context).withValues(alpha: 0.4),
              ),
              itemBuilder: (context, index) {
                final manufacturer = filtered[index];
                final isSelected = browser.current != null &&
                    browser.current!.name.trim().toLowerCase() == manufacturer.name.trim().toLowerCase() &&
                    !browser.isNew;
                return _dataRow(
                  manufacturer.name,
                  manufacturer.description ?? '—',
                  manufacturers,
                  isSelected: isSelected,
                );
              },
            );

            if (widget.isSplitView) {
              return Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [head, Expanded(child: listWidget)],
                ),
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  head,
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 380),
                    child: listWidget,
                  ),
                ],
              );
            }
          },
        ),
      ],
    );

    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: widget.isSplitView ? SizedBox(height: double.infinity, child: cardContent) : cardContent,
    );
  }

  Widget _headerRow(BuildContext context, List<String> visibleIds) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
      child: Row(
        children: [
          SelectBox(value: selectAllState(visibleIds), onChanged: () => toggleSelectAll(visibleIds)),
          Expanded(
            flex: 3,
            child: HoverTap(
              onTap: () => setState(() => _sortAscending = !_sortAscending),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      'MANUFACTURER / BRAND HOUSE',
                      style: AppTypography.label.copyWith(
                        color: AppColors.textMutedFor(context),
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 3),
                  AppIcon(
                    _sortAscending ? AppIcons.arrowUp : AppIcons.arrowDown,
                    size: 13,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
          ),
          _cell('DESCRIPTION / NOTES', flex: 5, header: true),
        ],
      ),
    );
  }

  Widget _dataRow(String name, String description, List<ManufacturerDto> allManufacturers, {required bool isSelected}) {
    final isDark = AppColors.isDark(context);
    final selectedBg = isDark ? AppColors.primary.withValues(alpha: 0.18) : AppColors.primary.withValues(alpha: 0.08);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: HoverTap(
        onTap: () => ref.read(manufacturerBrowserProvider.notifier).selectByName(name, allManufacturers),
        borderRadius: BorderRadius.circular(6),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          decoration: BoxDecoration(
            color: isSelected ? selectedBg : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: isSelected
                ? Border.all(
                    color: AppColors.primary.withValues(alpha: isDark ? 0.35 : 0.22),
                    width: 1,
                  )
                : null,
          ),
          padding: EdgeInsets.symmetric(
            vertical: widget.isSplitView ? 9 : 10,
            horizontal: 10,
          ),
          child: Row(
            children: [
              SelectBox(value: selectedIds.contains(name), onChanged: () => toggleSelected(name)),
              _cell(name, flex: 3, bold: isSelected, selected: isSelected),
              _cell(
                description,
                flex: 5,
                muted: description == '—',
                selected: isSelected,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cell(
    String text, {
    required int flex,
    bool header = false,
    bool bold = false,
    bool muted = false,
    bool selected = false,
  }) {
    TextStyle style;
    if (header) {
      style = AppTypography.label.copyWith(color: AppColors.textMutedFor(context));
    } else {
      style = AppTypography.body.copyWith(
        fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        color: selected
            ? AppColors.primary
            : muted
                ? AppColors.textMutedFor(context)
                : AppColors.textPrimaryFor(context),
      );
    }
    return Expanded(
      flex: flex,
      child: Text(text, overflow: TextOverflow.ellipsis, style: style),
    );
  }
}
