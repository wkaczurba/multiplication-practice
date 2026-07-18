import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/database_provider.dart';
import '../features/questioning/domain/session_controller.dart';

/// Wraps [child] with a hidden long-press gesture that opens a confirmation
/// dialog to delete all recorded results. Not discoverable from the regular
/// UI — meant for a parent/developer, not the child using the app.
class DeveloperMenuTrigger extends ConsumerWidget {
  final Widget child;

  const DeveloperMenuTrigger({super.key, required this.child});

  Future<void> _confirmAndClear(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete all results?'),
        content: const Text(
          'This permanently deletes every practice session and answer '
          'ever recorded. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete all results'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await ref.read(databaseProvider).clearAllData();
    ref.read(sessionControllerProvider.notifier).restart();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All results deleted.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onLongPress: () => _confirmAndClear(context, ref),
      child: child,
    );
  }
}
