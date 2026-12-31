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
import '../../data/models/category_dto.dart';
import '../category_browser_controller.dart';
import '../../../../shared/widgets/hover/hover.dart';

class CategoriesTable extends ConsumerStatefulWidget {
  const CategoriesTable({super.key, this.isSplitView = false});

  final bool isSplitView;

  @override
  ConsumerState<CategoriesTable> createState() => _CategoriesTableState();
}

class _CategoriesTableState extends ConsumerState<CategoriesTable> with BulkSelection {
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
    final categoriesAsync = ref.watch(categoriesListProvider);
    final browser = ref.watch(categoryBrowserProvider);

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
              kind: MasterKind.category,
              singular: 'category',
              plural: 'categories',
              listProvider: categoriesListProvider,
            ),
          )
        else
          Row(
            children: [
              Expanded(
                child: SectionHeader(
                  title: 'Categories Directory',
                  subtitle: widget.isSplitView ? 'Select a category to view & edit' : 'Tap a row to load it below',
                ),
              ),
              categoriesAsync.maybeWhen(
                data: (categories) => Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: StatusChip(label: '${categories.length} categories'),
                ),
                orElse: () => const SizedBox.shrink(),
              ),
              const MasterExportButton(kind: MasterExportKind.categories),
              SecondaryButton(
                label: 'New',
                icon: AppIcons.add,
                dense: true,
                onPressed: () => ref.read(categoryBrowserProvider.notifier).startNew(),
              ),
            ],
          ),
        const SizedBox(height: AppSpacing.sm),

        // Search Input
        AppTextField(
          label: '',
          hint: 'Search category name or description…',
          controller: _search,
          suffix: const AppIcon(AppIcons.search, size: 18),
        ),
        const SizedBox(height: AppSpacing.sm),

        // Table Body
        categoriesAsync.when(
          loading: () => const Expanded(
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          error: (error, _) => Expanded(
            child: Center(
              child: Text('Could not load categories: $error', style: AppTypography.bodyMuted),
            ),
          ),
          data: (categories) {
            // Keep browser synchronized
            if (categories.isNotEmpty &&
                (browser.categories.isEmpty || browser.categories.length != categories.length)) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                ref.read(categoryBrowserProvider.notifier).syncList(categories);
              });
            }

            final query = _search.text.trim().toLowerCase();
            var filtered = query.isEmpty
                ? categories
                : categories.where((category) {
                    return category.name.toLowerCase().contains(query) ||
                        (category.description ?? '').toLowerCase().contains(query);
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
                      Text('No categories match "$query".', style: AppTypography.bodyMuted),
                    ],
                  ),
                ),
              );
            }

            final listWidget = ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final category = filtered[index];
                final isSelected = browser.current != null &&
                    browser.current!.name.trim().toLowerCase() == category.name.trim().toLowerCase() &&
                    !browser.isNew;
                return _dataRow(
                  category,
                  categories,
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
                      'CATEGORY NAME',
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
          _cell('DESCRIPTION', flex: 5, header: true),
        ],
      ),
    );
  }

  Widget _dataRow(
    CategoryDto category,
    List<CategoryDto> allCategories, {
    required bool isSelected,
  }) {
    final isDark = AppColors.isDark(context);
    final selectedBg = isDark ? AppColors.primary.withValues(alpha: 0.18) : AppColors.primary.withValues(alpha: 0.08);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: HoverTap(
        onTap: () => ref.read(categoryBrowserProvider.notifier).selectByName(category.name, allCategories),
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
              SelectBox(value: selectedIds.contains(category.name), onChanged: () => toggleSelected(category.name)),
              _cell(
                category.name,
                flex: 3,
                bold: isSelected,
                selected: isSelected,
              ),
              _cell(
                category.description ?? '—',
                flex: 5,
                muted: (category.description ?? '').isEmpty,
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
            ? AppColors.textPrimaryFor(context)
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
