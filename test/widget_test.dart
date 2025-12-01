import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../lib/main.dart';

void main() {
  group('Bangla Calendar AI App Tests', () {
    testWidgets('App builds without errors', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(
        const ProviderScope(
          child: BanglaCalendarAI(),
        ),
      );

      // Verify that the app builds
      expect(find.byType(MaterialApp), findsOneWidget);
    });
  });
}