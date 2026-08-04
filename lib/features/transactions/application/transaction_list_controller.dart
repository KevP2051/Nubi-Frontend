import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../data/models/transaction.dart';
import '../data/transactions_repository.dart';
import 'tx_filter.dart';

class TxListState {
  const TxListState({
    this.items = const [],
    this.filter = const TxFilter(),
    this.limit = TransactionListController.pageSize,
    this.hasMore = true,
    this.loading = true,
    this.loadingMore = false,
    this.error,
  });

  final List<TransactionResponse> items;
  final TxFilter filter;

  final int limit;

  final bool hasMore;
  final bool loading;
  final bool loadingMore;

  final ApiException? error;

  TxListState copyWith({
    List<TransactionResponse>? items,
    TxFilter? filter,
    int? limit,
    bool? hasMore,
    bool? loading,
    bool? loadingMore,
    ApiException? error,
    bool clearError = false,
  }) =>
      TxListState(
        items: items ?? this.items,
        filter: filter ?? this.filter,
        limit: limit ?? this.limit,
        hasMore: hasMore ?? this.hasMore,
        loading: loading ?? this.loading,
        loadingMore: loadingMore ?? this.loadingMore,
        error: clearError ? null : (error ?? this.error),
      );
}

class TransactionListController extends Notifier<TxListState> {
  static const pageSize = 20;

  StreamSubscription<List<TransactionResponse>>? _sub;

  @override
  TxListState build() {
    ref.onDispose(() => _sub?.cancel());
    _listen(const TxFilter(), pageSize);

    unawaited(_sync());

    return const TxListState();
  }

  TransactionsRepository get _repo => ref.read(transactionsRepositoryProvider);

  void _listen(TxFilter filter, int limit) {
    _sub?.cancel();
    _sub = _repo.watch(filter, limit: limit).listen((items) {
      state = state.copyWith(
        items: items,
        loading: false,
        loadingMore: false,

        hasMore: items.length >= limit,
      );
    });
  }

  Future<void> refresh() => _sync();

  Future<void> _sync() async {
    final error = await ref.read(syncEngineProvider).run();
    if (!ref.mounted) return;
    state = error == null
        ? state.copyWith(clearError: true)
        : state.copyWith(error: error);
  }

  void loadMore() {
    if (!state.hasMore || state.loadingMore) return;
    final next = state.limit + pageSize;
    state = state.copyWith(limit: next, loadingMore: true);
    _listen(state.filter, next);
  }

  void setFilter(TxFilter filter) {
    state = TxListState(filter: filter);
    _listen(filter, pageSize);
  }
}

final transactionListControllerProvider =
    NotifierProvider<TransactionListController, TxListState>(
  TransactionListController.new,
);