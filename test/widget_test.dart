import 'package:flutter_test/flutter_test.dart';
import 'package:cookchefguide/main.dart';

void main() {
  testWidgets('App starts smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CookChefGuideApp());

    // Verify that the splash screen appears.
    expect(find.text('Cook Chef Guide'), findsWidgets);
  });
}
