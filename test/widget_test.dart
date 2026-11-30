import 'package:flutter_test/flutter_test.dart';
import 'package:sahyak_customer/main.dart';

void main() {
  testWidgets('Customer app renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SahyakCustomerApp());
    expect(find.text('Sahyak Customer'), findsWidgets);
  });
}
