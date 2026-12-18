// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:wispen/main.dart';
import 'package:wispen/data/wispen_database.dart';

void main() {
  setUpAll(() async {
    db = WispenDatabase('wispen-widget-test-key');
    await db.select(db.appPreferences).get();
  });

  testWidgets('Wispen renders the mobile finance home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WispenApp(needsWelcome: false));
    await tester.pump();
    expect(find.text('Your money, at a glance'), findsOneWidget);
  });
}
