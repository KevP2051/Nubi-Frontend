import 'package:flutter_test/flutter_test.dart';

import 'package:nubi/core/enums/transaction_type.dart';
import 'package:nubi/features/transactions/application/tx_filter.dart';

/// GET /transactions/summary accepts only `from`/`to`. Every other filter is
/// invisible to it, so the totals card must stay hidden whenever one is active
/// — otherwise the card would state a number for a different set of movements
/// than the list it sits above.
void main() {
  test('no filter at all is summarizable', () {
    expect(const TxFilter().summarizable, isTrue);
  });

  test('a pure date range is summarizable', () {
    final filter = TxFilter(from: DateTime(2026, 7), to: DateTime(2026, 7, 31));
    expect(filter.summarizable, isTrue);
  });

  test('filters the endpoint ignores are not summarizable', () {
    // Each of these would make the totals describe a wider set than the list.
    expect(const TxFilter(type: TransactionType.expense).summarizable, isFalse);
    expect(const TxFilter(categoryId: 'abc').summarizable, isFalse);
    expect(const TxFilter(minAmount: 1000).summarizable, isFalse);
    expect(const TxFilter(maxAmount: 5000).summarizable, isFalse);
    expect(const TxFilter(search: 'netflix').summarizable, isFalse);
  });

  test('a blank search does not block the totals', () {
    // The search box submits '' when cleared; that is no filter at all, and
    // toQuery() already drops it.
    expect(const TxFilter(search: '').summarizable, isTrue);
    expect(const TxFilter(search: '   ').summarizable, isTrue);
    expect(const TxFilter(search: '  ').toQuery().containsKey('search'), isFalse);
  });
}
