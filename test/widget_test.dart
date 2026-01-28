import 'package:flutter_test/flutter_test.dart';
import 'package:commission_management/main.dart';

void main() {
  testWidgets('Commission Tracker smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CommissionTrackerApp());

    // Verify that the splash screen is displayed
    expect(find.text('Commission Tracker'), findsOneWidget);
    expect(find.text('Track your sales and commissions'), findsOneWidget);

    // Wait for the splash screen timer to complete
    await tester.pumpAndSettle(const Duration(seconds: 4));

    // Now we should be on the login screen
    expect(find.text('Welcome Back!'), findsOneWidget);
  });
}
