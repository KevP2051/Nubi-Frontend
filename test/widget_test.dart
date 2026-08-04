import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nubi/app.dart';
import 'package:nubi/core/storage/prefs_storage.dart';

void main() {
  // Plus Jakarta Sans is bundled (no runtime network fetch), so tests render
  // the real font offline with no pending timers to flush.
  testWidgets('App boots and mounts MaterialApp', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prefsStorageProvider.overrideWithValue(PrefsStorage(prefs)),
        ],
        child: const NubiApp(),
      ),
    );
    // Let flutter_animate's 0ms start timers fire and become tickers before we
    // assert or tear down.
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byType(MaterialApp), findsOneWidget);

    // Dispose the tree (cancels the mascot's looping tickers), then flush any
    // one-shot timers still queued so the binding sees a clean slate.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
