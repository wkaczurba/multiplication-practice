import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/sort_mode.dart';
import '../../domain/stats_providers.dart';

class SortSelector extends ConsumerWidget {
  const SortSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(sortModeProvider);
    return SegmentedButton<SortMode>(
      segments: [
        for (final mode in SortMode.values)
          ButtonSegment(value: mode, label: Text(mode.label)),
      ],
      selected: {selected},
      onSelectionChanged: (values) =>
          ref.read(sortModeProvider.notifier).state = values.first,
    );
  }
}
