import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/logging/logger_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../application/delete_all_data.dart';

/// SCR-33 (no design image; PO approved the proposal): explain, then confirm in a dialog before
/// deleting everything on the device (FR-XM01-06). Two deliberate steps, no shortcut.
class DeleteDataScreen extends ConsumerStatefulWidget {
  const DeleteDataScreen({super.key});

  @override
  ConsumerState<DeleteDataScreen> createState() => _DeleteDataScreenState();
}

class _DeleteDataScreenState extends ConsumerState<DeleteDataScreen> {
  bool _busy = false;

  Future<void> _run() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteDataConfirmTitle),
        content: Text(l10n.deleteDataConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.deleteDataButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final done = await deleteAllUserData(ref);
      if (!done) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.deleteDataBusy)));
        return;
      }
      router.go('/');
    } on Object catch (e, st) {
      ref.read(loggerProvider).error('Deleting all data failed', e, st);
      messenger.showSnackBar(SnackBar(content: Text(l10n.deleteDataFailed)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsDeleteData)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.deleteDataIntro,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 32),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: _busy ? null : _run,
            child: Text(l10n.deleteDataButton),
          ),
        ],
      ),
    );
  }
}
