import 'package:flutter_test/flutter_test.dart';
import 'package:sahyak_customer/main.dart';
import 'package:sahyak_customer/ui/screens/customer_app_shell.dart';

void main() {
  testWidgets('Customer app renders smoke test and navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const SahyakCustomerApp());
    expect(find.byType(CustomerAppShell), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Solar'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
  });
}
