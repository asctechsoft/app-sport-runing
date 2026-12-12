import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format/metric_format.dart';
import '../../../data/activity/activity_providers.dart';
import '../../../data/preferences/settings_providers.dart';
import '../../../l10n/app_localizations.dart';
import 'activity_tile.dart';

/// SCR-19 History: totals header, paged list, and loading / empty / error states.
class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final history = ref.watch(historyProvider);
    final unit = ref.watch(unitPreferencesProvider).distance;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabHistory)),
      body: history.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.historyLoadError),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => ref.invalidate(historyProvider),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
        data: (state) {
          if (state.items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.history,
                      size: 56,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.historyEmptyTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(l10n.historyEmptyBody, textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }
          return ListView(
            children: [
              const _StatsHeader(),
              for (final r in state.items)
                ActivityTile(
                  record: r,
                  unit: unit,
                  onTap: () => context.push('/activity/${r.id}'),
                ),
              if (state.hasMore)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: state.loadingMore
                      ? const Center(child: CircularProgressIndicator())
                      : OutlinedButton(
                          onPressed: ref
                              .read(historyProvider.notifier)
                              .loadMore,
                          child: Text(
                            state.loadMoreFailed ? l10n.retry : l10n.loadMore,
                          ),
                        ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatsHeader extends ConsumerWidget {
  const _StatsHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final unit = ref.watch(unitPreferencesProvider).distance;
    final stats = ref.watch(activityStatsProvider).value;
    if (stats == null) return const SizedBox.shrink();
    final textTheme = Theme.of(context).textTheme;
    Widget cell(String label, String value) => Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(label, style: textTheme.bodySmall),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          cell(l10n.statsCountLabel, '${stats.count}'),
          cell(
            l10n.statsDistanceLabel,
            formatDistance(stats.totalDistanceM, unit),
          ),
          cell(l10n.statsTimeLabel, formatDuration(stats.totalMovingTimeMs)),
        ],
      ),
    );
  }
}
