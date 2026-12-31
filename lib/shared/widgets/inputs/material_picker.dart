import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/masters/data/masters_providers.dart';
import '../../../features/sales/data/models/material_dto.dart';
import 'app_text_field.dart';
import '../hover/hover.dart';

/// Finds an item by name, SCM code or scanned barcode (Enter picks the
/// highlighted match). Give it a new [key] to clear it.
class MaterialPicker extends ConsumerWidget {
  const MaterialPicker({super.key, required this.onSelected, this.label = 'Item *'});

  final ValueChanged<MaterialDto?> onSelected;
  final String label;

  static String nameOf(MaterialDto m) => '${m.name} · ${m.packing}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materials = ref.watch(materialsListProvider).valueOrNull ?? const <MaterialDto>[];
    return LayoutBuilder(builder: (context, box) {
      return Autocomplete<MaterialDto>(
        displayStringForOption: nameOf,
        optionsBuilder: (value) {
          final q = value.text.trim().toLowerCase();
          if (q.isEmpty) return const [];
          final exact = materials.where((m) => m.barcode.toLowerCase() == q || m.scmCode.toLowerCase() == q);
          if (exact.isNotEmpty) return exact;
          return materials
              .where((m) => nameOf(m).toLowerCase().contains(q) || m.scmCode.toLowerCase().contains(q))
              .take(20);
        },
        onSelected: onSelected,
        fieldViewBuilder: (context, controller, focus, submit) => AppTextField(
          label: label,
          hint: 'Scan, or type a name or SCM code',
          controller: controller,
          focusNode: focus,
          // Typing again after a pick means a different item.
          onChanged: (_) => onSelected(null),
          onSubmitted: (_) => submit(),
        ),
        optionsViewBuilder: (context, pick, options) => Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4,
            color: AppColors.backgroundFor(context),
            borderRadius: BorderRadius.circular(AppRadius.sm),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 260, maxWidth: box.maxWidth),
              child: ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                children: [
                  for (final (i, m) in options.indexed)
                    HoverTap(
                      onTap: () => pick(m),
                      child: Container(
                        color: AutocompleteHighlightedOption.of(context) == i
                            ? AppColors.primarySoftFor(context)
                            : null,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                        child: Row(children: [
                          Expanded(
                            child: Text(nameOf(m),
                                maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTypography.bodyFor(context)),
                          ),
                          const SizedBox(width: 8),
                          Text('${m.stockQty} in stock', style: AppTypography.captionFor(context)),
                        ]),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
