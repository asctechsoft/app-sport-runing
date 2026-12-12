import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'activity_record.dart';
import 'activity_repository.dart';

const historyPageSize = 20;

class HistoryState {
  const HistoryState({
    required this.items,
    required this.hasMore,
    this.loadingMore = false,
    this.loadMoreFailed = false,
  });

  final List<ActivityRecord> items;
  final bool hasMore;
  final bool loadingMore;
  final bool loadMoreFailed;

  HistoryState copyWith({
    List<ActivityRecord>? items,
    bool? hasMore,
    bool? loadingMore,
    bool? loadMoreFailed,
  }) => HistoryState(
    items: items ?? this.items,
    hasMore: hasMore ?? this.hasMore,
    loadingMore: loadingMore ?? this.loadingMore,
    loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
  );
}

/// History list with local paging (FR-M04-04). AsyncValue gives loading / data / error states.
class HistoryNotifier extends AsyncNotifier<HistoryState> {
  @override
  Future<HistoryState> build() async {
    final items = await ref
        .read(activityRepositoryProvider)
        .list(limit: historyPageSize);
    return HistoryState(items: items, hasMore: items.length == historyPageSize);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(
      current.copyWith(loadingMore: true, loadMoreFailed: false),
    );
    try {
      final next = await ref
          .read(activityRepositoryProvider)
          .list(limit: historyPageSize, offset: current.items.length);
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...next],
          hasMore: next.length == historyPageSize,
          loadingMore: false,
        ),
      );
    } on Object {
      state = AsyncData(
        current.copyWith(loadingMore: false, loadMoreFailed: true),
      );
    }
  }
}

final historyProvider = AsyncNotifierProvider<HistoryNotifier, HistoryState>(
  HistoryNotifier.new,
);

/// All-time totals for the history header (FR-M04-12/13).
final activityStatsProvider = FutureProvider<ActivityStats>(
  (ref) => ref.read(activityRepositoryProvider).stats(),
);

/// Most recent saved activity for Home; null when there is none.
final latestActivityProvider = FutureProvider<ActivityRecord?>((ref) async {
  final list = await ref.read(activityRepositoryProvider).list(limit: 1);
  return list.isEmpty ? null : list.first;
});

final activityDetailProvider = FutureProvider.family<ActivityRecord?, String>(
  (ref, id) => ref.read(activityRepositoryProvider).get(id),
);

/// Call after anything that changes saved activities so lists and totals reload.
void invalidateActivityData(Ref ref) {
  ref.invalidate(historyProvider);
  ref.invalidate(activityStatsProvider);
  ref.invalidate(latestActivityProvider);
}
