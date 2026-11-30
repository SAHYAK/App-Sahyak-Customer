import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahyak_customer/main.dart';
import 'package:sahyak_customer/ui/screens/customer_app_shell.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/support_warranty_screen.dart';

void main() {
  testWidgets('Customer app renders smoke test and navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const SahyakCustomerApp());
    expect(find.byType(CustomerAppShell), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Solar'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
  });

  testWidgets('SupportWarrantyScreen renders claim form and triggers success', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SupportWarrantyScreen()));
    expect(find.text('Warranty & Free Rework'), findsOneWidget);
    expect(find.text('30-Day Free Rework Active'), findsOneWidget);
    expect(find.text('Book Free Revisit'), findsOneWidget);

    await tester.tap(find.text('Book Free Revisit'));
    await tester.pumpAndSettle();

    expect(find.text('Free Revisit Confirmed'), findsOneWidget);
    expect(find.text('Back to Booking'), findsOneWidget);
  });

  testWidgets('ManageAddressesScreen renders saved addresses', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ManageAddressesScreen()));
    expect(find.text('Saved Addresses'), findsOneWidget);
    expect(find.text('Flat A-402, Gokul Horizon CHS'), findsOneWidget);
    expect(find.text('Add New Address'), findsOneWidget);
  });

  testWidgets('InvoiceDetailScreen renders tax invoice breakdown', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: InvoiceDetailScreen(
        bookingTitle: 'Main MCB Breaker Replacement',
        invoiceNumber: 'INV-2026-9041',
        date: '12 Nov 2026',
        baseAmount: 299,
        taxes: 50,
        technicianName: 'Sanjay Verma',
        isWarrantyActive: true,
      ),
    ));
    expect(find.text('Tax Invoice & Warranty'), findsOneWidget);
    expect(find.text('Total Amount Paid'), findsOneWidget);
    expect(find.text('₹349'), findsOneWidget);
    expect(find.text('Claim Free Warranty Rework'), findsOneWidget);
  });
}
