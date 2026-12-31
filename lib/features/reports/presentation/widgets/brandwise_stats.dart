import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/data/stat_strip.dart';
import '../../data/brandwise_report_provider.dart';
import '../../data/counter_brandwise_report_provider.dart';

/// Bottles sold per register section, for the Brandwise filter card.
class BrandwiseStats extends ConsumerWidget {
  const BrandwiseStats({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sold = ref.watch(brandwiseViewModeProvider) == BrandwiseViewMode.brandwise
        ? ref.watch(brandwiseReportProvider).valueOrNull?.categories
            .map((c) => (c.name, c.subtotal.sale.total)).toList()
        : ref.watch(counterBrandwiseReportProvider).valueOrNull?.categories
            .map((c) => (c.name, c.subtotal.sale.total)).toList();
    String of(String name) => sold == null ? '—' : '${sold.where((c) => c.$1 == name).fold(0, (s, c) => s + c.$2)}';
    return StatStrip(stats: [
      (label: 'Fermented sold', value: of('FERMENTED BEER')),
      (label: 'Mild sold', value: of('MILD BEER')),
      (label: 'Wine sold', value: of('WINE')),
      (label: 'Total sold', value: sold == null ? '—' : '${sold.fold(0, (s, c) => s + c.$2)}'),
    ]);
  }
}
