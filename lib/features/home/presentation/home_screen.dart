import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/activity/activity_providers.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';
import '../../history/presentation/activity_tile.dart';

/// SCR-05 Home (phase 1, minimal). Based on the approved Home design (UI-13/14) with all
/// phase 2+ content removed (steps, weekly activity, reminders, streak; FR-M06-05).
/// The recent-run card shows the empty state until activities exist (batches 3-4).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.now});

  /// Fixed date for tests; defaults to the current date.
  final DateTime? now;

  Widget _emptyCard(BuildContext context, AppLocalizations l10n) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return _outlined(
      context,
      Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: scheme.surfaceContainerHighest,
            child: Icon(Icons.directions_run, size: 36, color: scheme.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.homeRecentEmptyTitle, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(l10n.homeRecentEmptyBody, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final date = now ?? DateTime.now();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.homeDateHeading(date),
              style: textTheme.labelLarge?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              l10n.homeToday,
              style: textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 24),
            _ReadyCard(
              title: l10n.homeReadyTitle,
              subtitle: l10n.homeReadySubtitle,
              action: l10n.homeStartRun,
              onStart: () => context.go('/run'),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.homeRecentTitle,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _RecentActivity(empty: _emptyCard(context, l10n)),
          ],
        ),
      ),
    );
  }
}

Widget _outlined(BuildContext context, Widget child, {VoidCallback? onTap}) {
  final scheme = Theme.of(context).colorScheme;
  return Card(
    elevation: 0,
    clipBehavior: Clip.antiAlias,
    color: scheme.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: scheme.outlineVariant),
    ),
    child: InkWell(
      onTap: onTap,
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}

/// Latest saved activity, or the empty state. Loading and read errors are shown honestly.
class _RecentActivity extends ConsumerWidget {
  const _RecentActivity({required this.empty});

  final Widget empty;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final unit = ref.watch(unitPreferencesProvider).distance;
    return ref
        .watch(latestActivityProvider)
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => _outlined(
            context,
            Row(
              children: [
                Expanded(child: Text(l10n.historyLoadError)),
                TextButton(
                  onPressed: () => ref.invalidate(latestActivityProvider),
                  child: Text(l10n.retry),
                ),
              ],
            ),
          ),
          data: (r) {
            if (r == null) return empty;
            return _outlined(
              context,
              Row(
                children: [
                  Icon(activityIcon(r.type), size: 36),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activityTitle(l10n, r),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(activitySummaryLine(l10n, r, unit)),
                      ],
                    ),
                  ),
                ],
              ),
              onTap: () => context.push('/activity/${r.id}'),
            );
          },
        );
  }
}

class _ReadyCard extends StatelessWidget {
  const _ReadyCard({
    required this.title,
    required this.subtitle,
    required this.action,
    required this.onStart,
  });

  final String title;
  final String subtitle;
  final String action;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.headlineSmall?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onStart,
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.surface,
                    foregroundColor: scheme.primary,
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  iconAlignment: IconAlignment.end,
                  label: Text(action),
                ),
              ],
            ),
          ),
          Icon(Icons.alt_route, size: 72, color: scheme.secondaryContainer),
        ],
      ),
    );
  }
}
