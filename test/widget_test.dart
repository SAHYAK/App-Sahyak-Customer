import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahyak_customer/di/composition_root.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/catalog_search.dart';
import 'package:sahyak_customer/domain/customer_repository.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';
import 'package:sahyak_customer/main.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/ui/screens/bookings_screen.dart';
import 'package:sahyak_customer/ui/screens/cart_summary_screen.dart';
import 'package:sahyak_customer/ui/screens/category_services_screen.dart';
import 'package:sahyak_customer/ui/screens/checkout_confirm_screen.dart';
import 'package:sahyak_customer/ui/screens/city_selector_sheet.dart';
import 'package:sahyak_customer/ui/screens/customer_app_shell.dart';
import 'package:sahyak_customer/ui/screens/electrician_service_screen.dart';
import 'package:sahyak_customer/ui/screens/facility_amc_screen.dart';
import 'package:sahyak_customer/ui/screens/help_topics_screen.dart';
import 'package:sahyak_customer/ui/screens/hq_upi_qr_screen.dart';
import 'package:sahyak_customer/ui/screens/plumbing_service_screen.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/screens/phone_otp_gateway_screen.dart';
import 'package:sahyak_customer/ui/screens/profile_screen.dart';
import 'package:sahyak_customer/ui/screens/search_services_screen.dart';
import 'package:sahyak_customer/ui/screens/slot_booking_sheet.dart';
import 'package:sahyak_customer/ui/screens/sub_category_pricing_screen.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';
import 'package:sahyak_customer/ui/widgets/service_scope_card.dart';

void main() {
  testWidgets('Customer shell renders 3-tab navigation & 4 prime home trades', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const ProviderScope(child: SahyakCustomerApp()));
    await tester.pumpAndSettle();

    expect(find.byType(CustomerAppShell), findsOneWidget);
    expect(find.text('Sahyak'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Sahyak Sathi'), findsNothing);
    expect(find.text('Referral'), findsNothing);

    expect(find.text('Search for services'), findsOneWidget);
    expect(find.text('Prime Home Services'), findsOneWidget);
    expect(find.text('Plumbing'), findsWidgets);
    expect(find.text('Electrician'), findsWidgets);
    expect(find.text('Carpenter'), findsWidgets);
    expect(find.text('Masonry Work'), findsWidgets);

    expect(find.text('Female Salon & Spa'), findsNothing);
    expect(find.text('AC Service'), findsNothing);
    expect(find.text('Solar Panel Installation'), findsNothing);
    expect(find.text('Pest Control'), findsNothing);
    expect(find.text('Caretaker'), findsNothing);

    // Verify Option 2 collapsing header: location scrolls away, search bar stays pinned
    expect(find.text('Virar West, Mumbai - 401303'), findsOneWidget);
    await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -180));
    await tester.pumpAndSettle();
    expect(find.text('Virar West, Mumbai - 401303'), findsNothing);
    expect(find.text('Search for services'), findsOneWidget);
  });

  testWidgets('CategoryServicesScreen displays SH safe badge, Rate Card trigger & bottom cart dock', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: CategoryServicesScreen(category: kAllCategories.first),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SH safe'), findsOneWidget);
    expect(find.text('View Rate Card'), findsOneWidget);
    expect(find.text('8 service categories available'), findsOneWidget);
    expect(find.text('View Cart'), findsOneWidget);
  });

  testWidgets('CartSummaryScreen shows Selected Services and Select date 2x2 grid', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: CartSummaryScreen())));
    await tester.pumpAndSettle();

    expect(find.text('Summary'), findsOneWidget);
    expect(find.text('Selected Services (3 items)'), findsOneWidget);
    expect(find.text('Select date'), findsOneWidget);
    expect(find.text('Frequently added together'), findsOneWidget);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: CheckoutConfirmScreen(scheduledDateLabel: 'Tomorrow, 05 Dec'))));
    await tester.pumpAndSettle();
    expect(find.text('3 trade specialists assigned'), findsOneWidget);
    expect(find.text('04:00 PM - 06:00 PM'), findsOneWidget);
    expect(find.text('7:13 PM'), findsNothing);
    expect(find.text('Sink Mixer & Tap Replacement'), findsOneWidget);
    expect(find.text('MCB Single Pole Swap & Trip Check'), findsOneWidget);
    expect(find.text('Cupboard Hinge & Channel Repair'), findsOneWidget);
    expect(find.text('Problem Photo & Note (Optional)'), findsOneWidget);
    expect(find.text('Sahyak Sathi'), findsNothing);
  });

  test('CatalogSearch resolves every trending tag, multi-word query, and sub-category', () {
    for (final tag in kTrendingSearchTags) {
      final hits = CatalogSearch.search(tag);
      expect(hits, isNotEmpty, reason: 'Trending tag "$tag" must match services');
    }
    expect(CatalogSearch.search('Pipe Leak Fix').first.service?.id, 'srv_plumb_leak');
    expect(CatalogSearch.search('MCB Repair').first.service?.id, 'srv_elec_mcb');
    expect(CatalogSearch.search('Tile Grouting').first.service?.id, 'srv_mas_tile');
    expect(CatalogSearch.search('door lock').first.service?.id, 'srv_carp_door');
    expect(CatalogSearch.search('drain unblock').first.subCategory.id, 'plumb_drain');
    expect(CatalogSearch.search('granite').first.subCategory.id, 'mas_granite');
    expect(CatalogSearch.search('zzz_nonexistent'), isEmpty);
  });

  testWidgets('SearchServicesScreen renders Trending searches chips & filters live to sub-category pricing', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: SearchServicesScreen())));
    await tester.pumpAndSettle();

    expect(find.text('Trending searches'), findsOneWidget);
    expect(find.text('MCB Repair'), findsOneWidget);

    await tester.tap(find.text('MCB Repair'));
    await tester.pumpAndSettle();
    expect(find.textContaining('MCB Single Pole Swap'), findsOneWidget);

    await tester.tap(find.textContaining('MCB Single Pole Swap').first);
    await tester.pumpAndSettle();
    expect(find.text('MCB Replacement'), findsOneWidget);
    expect(find.text('Fault Inspection'), findsNothing);
  });

  testWidgets('ProfileScreen Share card, HelpTopicsScreen & PhoneOtpGatewayScreen render cleanly', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ProfileScreen())));
    await tester.pumpAndSettle();
    expect(find.text('Share Sahyak App'), findsOneWidget);
    expect(find.text('Copy Play Store Link'), findsOneWidget);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: HelpTopicsScreen())));
    await tester.pumpAndSettle();
    expect(find.text('All Topics'), findsOneWidget);
    expect(find.text('Claim Warranty'), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: PhoneOtpGatewayScreen())));
    await tester.pumpAndSettle();
    expect(find.text('Get Verification OTP'), findsOneWidget);
    expect(find.text('Skip  >'), findsOneWidget);
  });

  testWidgets('Guest logged-out state flows work when logging out', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SahyakCustomerApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log Out'));
    await tester.pumpAndSettle();

    expect(find.text('Sign In Required'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });

  testWidgets('Home and post-service screens exclude removed warranty and trade-count chips', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SahyakCustomerApp()));
    await tester.pumpAndSettle();
    expect(find.text('4 Core Trades'), findsNothing);

    await tester.pumpWidget(const MaterialApp(home: ManageAddressesScreen()));
    expect(find.text('Saved Addresses'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(
        home: InvoiceDetailScreen(
          bookingTitle: 'Main MCB Breaker Replacement',
          invoiceNumber: 'INV-2026-9041',
          date: '12 Nov 2026',
          baseAmount: 299,
          taxes: 50,
          technicianName: 'Sanjay Verma',
        ),
      ),
    );
    expect(find.text('Tax Invoice'), findsOneWidget);
    expect(find.text('Claim Free Warranty Rework'), findsNothing);
    expect(find.text('₹349'), findsOneWidget);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ProfileScreen())));
    await tester.pumpAndSettle();
    expect(find.text('Claim 30-Day Warranty'), findsNothing);
  });

  test('CustomerRepository persists cart and bookings across notifier updates', () async {
    final repo = _MemoryCustomerRepo();
    final container = ProviderContainer(
      overrides: [customerRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(customerSessionProvider.notifier);
    await Future<void>.delayed(Duration.zero);

    notifier.addService(kAllServices[4]);
    expect(repo.savedCartCount, 1);

    notifier.placeBooking(
      scheduledDate: 'Tomorrow, 01 Dec',
      preferredTime: '10:00 AM',
      paymentMethod: 'Pay after service',
    );
    expect(repo.savedBookingsCount, 1);
    expect(container.read(customerSessionProvider).cartItemCount, 0);
  });

  testWidgets('OrderTrackingScreen displays aligned BK-90482, OTP 8341 & GST invoice breakdown', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: OrderTrackingScreen())));
    await tester.pumpAndSettle();

    expect(find.text('Live Booking BK-90482'), findsOneWidget);
    expect(find.text('Ramesh Sharma'), findsOneWidget);
    expect(find.text('₹748'), findsOneWidget);
    expect(find.text('₹634'), findsOneWidget);
    expect(find.text('₹114'), findsOneWidget);
  });

  testWidgets('Bookings Previous tab and CitySelectorSheet render without overflow or layout crash',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: BookingsScreen())));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('Main MCB Breaker Replacement'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: CitySelectorSheet(
              currentCity: 'Virar West, Mumbai - 401303',
              onCitySelected: (_, _) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ahmedabad Shivalik'), findsOneWidget);
  });

  testWidgets('Prime trade desks strip routes cleanly to Plumbing & Electrician screens', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const ProviderScope(child: SahyakCustomerApp()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Plumbing & Pumps'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Plumbing & Pumps'));
    await tester.pumpAndSettle();

    expect(find.text('Plumbing & Pumps'), findsOneWidget);
    await tester.tap(find.text('Plumbing & Pumps'));
    await tester.pumpAndSettle();
    expect(find.byType(PlumbingServiceScreen), findsOneWidget);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ElectricianServiceScreen())));
    await tester.pumpAndSettle();
    expect(find.byType(ElectricianServiceScreen), findsOneWidget);
  });

  testWidgets('FacilityAmcScreen Book Site Inspection persists trade booking', (WidgetTester tester) async {
    final tradeRepo = _MemoryCustomerRepo();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [customerRepositoryProvider.overrideWithValue(tradeRepo)],
        child: const MaterialApp(home: FacilityAmcScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Facility & Society AMC'), findsOneWidget);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -400));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Book Site Inspection'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(
      find.text('AMC inspection saved to Bookings. Commercial Engineer will visit tomorrow.'),
      findsOneWidget,
    );
    expect(tradeRepo.savedBookingsCount, 1);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  test('CustomerSessionNotifier placeTradeBooking saves survey booking immediately', () async {
    final repo = _MemoryCustomerRepo();
    final container = ProviderContainer(
      overrides: [customerRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(customerSessionProvider.notifier);
    await Future<void>.delayed(Duration.zero);
    notifier.placeTradeBooking(
      summary: '5 kW On-Grid Rooftop Solar Survey',
      estimatedInr: 499,
      proLabel: 'Solar EPC Surveyor',
    );
    expect(repo.savedBookingsCount, 1);
    expect(
      container.read(customerSessionProvider).upcomingBookings.first.serviceSummary,
      '5 kW On-Grid Rooftop Solar Survey',
    );
    expect(
      container.read(customerSessionProvider).upcomingBookings.first.status,
      'Confirmed · Crew Assigned',
    );
    notifier.rateInvoice('INV-2026-9041', 5);
    expect(container.read(customerSessionProvider).invoiceRatings['INV-2026-9041'], 5);
    expect(await repo.loadRatings(), {'INV-2026-9041': 5});
  });

  testWidgets('Native device bridge invokes dialPhone, openUrl, and shareText intents', (WidgetTester tester) async {
    const channel = MethodChannel('in.sahyak/device_bridge');
    final recorded = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      recorded.add(call);
      return true;
    });
    addTearDown(() => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: HelpTopicsScreen())));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('+91 1800-209-4242'), 200);
    await tester.tap(find.text('+91 1800-209-4242'));
    await tester.pump();
    expect(recorded.any((c) => c.method == 'dialPhone' && c.arguments['phone'] == '+91 1800-209-4242'), isTrue);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: OrderTrackingScreen())));
    await tester.pumpAndSettle();
    await tester.tap(find.text('WhatsApp'));
    await tester.pump();
    expect(recorded.any((c) => c.method == 'openUrl' && (c.arguments['url'] as String).startsWith('https://wa.me/')), isTrue);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ProfileScreen())));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Share Link'));
    await tester.tap(find.text('Share Link'));
    await tester.pumpAndSettle();
    expect(recorded.any((c) => c.method == 'shareText'), isTrue);
  });

  testWidgets('SahyakIcons renders all 48 bespoke vector emblems and replaces legacy stock icons',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Wrap(
              children: [
                SahyakIcons.sahyakTab(active: true),
                SahyakIcons.bookingsTab(active: true),
                SahyakIcons.profileTab(active: true),
                SahyakIcons.serviceBag(),
                SahyakIcons.plumbing(),
                SahyakIcons.electrician(),
                SahyakIcons.carpenter(),
                SahyakIcons.masonry(),
                SahyakIcons.shSafe(),
                SahyakIcons.rateCard(),
                SahyakIcons.warranty30d(),
                SahyakIcons.partnerCity(),
                SahyakIcons.homePin(),
                SahyakIcons.jobScope(),
                SahyakIcons.siteInspection(),
                SahyakIcons.popularFlame(),
                SahyakIcons.morningSlot(),
                SahyakIcons.afternoonSlot(),
                SahyakIcons.eveningSlot(),
                SahyakIcons.arrivalWindow(),
                SahyakIcons.autoDispatch(),
                SahyakIcons.payAfterService(),
                SahyakIcons.payOnlineNow(),
                SahyakIcons.editCheckout(),
                SahyakIcons.specialistEnRoute(),
                SahyakIcons.startOtpGate(),
                SahyakIcons.policeVerified(),
                SahyakIcons.liveStatusSync(),
                SahyakIcons.whatsAppChat(),
                SahyakIcons.gstInvoice(),
                SahyakIcons.rateService(),
                SahyakIcons.freeReworkShield(),
                SahyakIcons.parentsBungalow(),
                SahyakIcons.officeClinic(),
                SahyakIcons.addAddressPin(),
                SahyakIcons.helpSafety(),
                SahyakIcons.shareAppHub(),
                SahyakIcons.shareLinkTray(),
                SahyakIcons.copyStoreLink(),
                SahyakIcons.logOutThreshold(),
                SahyakIcons.accountTopic(),
                SahyakIcons.gettingStarted(),
                SahyakIcons.safetyHelpline(),
                SahyakIcons.dispatchDesk(),
                SahyakIcons.brandMark(),
                SahyakIcons.signInHeroCrest(),
                SahyakIcons.privateSmsOtp(),
                SahyakIcons.paymentWallet(),
              ],
            ),
          ),
        ),
      ),
    );
    expect(find.byType(CustomPaint), findsAtLeastNWidgets(48));

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(home: CategoryServicesScreen(category: kAllCategories.first)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bolt_outlined), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: OrderTrackingScreen())));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.directions_bike_rounded), findsNothing);
    expect(find.byIcon(Icons.sync_rounded), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ManageAddressesScreen())));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.apartment_rounded), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: PhoneOtpGatewayScreen())));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.handyman_rounded), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: HelpTopicsScreen())));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.security_rounded), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: SahyakCustomerApp()));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.confirmation_number_outlined), findsNothing);
    expect(find.byIcon(Icons.confirmation_number_rounded), findsNothing);
  });

  testWidgets('Dedicated sub-service & SKU assets resolve cleanly without placeholder headshots',
      (WidgetTester tester) async {
    for (final cat in kAllCategories) {
      final paths = cat.subCategories.map((s) => s.imageAsset).toList();
      expect(paths.every((p) => p.startsWith('assets/images/services/')), isTrue);
      expect(paths.toSet().length, greaterThanOrEqualTo(6), reason: '${cat.id} should map 6 distinct service images');
      for (final p in paths) {
        final data = await rootBundle.load(p);
        expect(data.lengthInBytes, greaterThan(1000));
      }
    }
    for (final srv in kAllServices) {
      expect(srv.imageAsset.startsWith('assets/images/services/'), isTrue);
      final data = await rootBundle.load(srv.imageAsset);
      expect(data.lengthInBytes, greaterThan(1000));
    }
  });

  testWidgets('Cross-trade isolation, 8-card domains, synonym fallback, address polish & HQ UPI QR flow',
      (WidgetTester tester) async {
    // 1. Cross-trade add-on & ServiceScopeCard isolation
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: SubCategoryPricingScreen(
            category: kAllCategories.first,
            subCategory: kAllCategories.first.subCategories[1],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Add-on: Valve & Washer Seal Kit'), findsOneWidget);
    expect(find.text('Add-on: Earthing Continuity Test'), findsNothing);

    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: ServiceScopeCard(categoryId: 'plumbing'))));
    expect(find.text('Tap & Mixer'), findsOneWidget);
    expect(find.text('MCB & Panel'), findsNothing);
    expect(find.text('Tile & Seal'), findsNothing);

    // 2. Bookings offline copy, consolidated manage sheet & clean Plumbing previous seed
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: BookingsScreen())));
    await tester.pumpAndSettle();
    expect(find.text('Offline Ready'), findsOneWidget);
    expect(find.text('Local SQLite'), findsNothing);
    expect(find.text('Reschedule'), findsNothing);
    expect(find.text('Cancel Booking'), findsNothing);
    await tester.tap(find.byTooltip('Manage booking'));
    await tester.pumpAndSettle();
    expect(find.text('Reschedule'), findsOneWidget);
    expect(find.text('Cancel Booking'), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('Under-Sink Plumbing & RO Inlet Valve Fix'), findsOneWidget);
    expect(find.text('RO Water Purifier Filter Swap'), findsNothing);

    // 3. Saved addresses typo & default address consistency
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ManageAddressesScreen())));
    await tester.pumpAndSettle();
    expect(find.textContaining('Bungalow 4'), findsOneWidget);
    expect(find.textContaining('Bunglow 4'), findsNothing);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: Scaffold(body: SlotBookingSheet(totalPrice: 299)))));
    await tester.pumpAndSettle();
    expect(find.textContaining('Flat A-402, Gokul Horizon CHS'), findsOneWidget);

    // 4. Search synonyms + fallback inspection CTA
    expect(CatalogSearch.search('commode leaking'), isNotEmpty);
    expect(CatalogSearch.search('geyser tripping'), isNotEmpty);
    expect(CatalogSearch.search('door jammed'), isNotEmpty);
    expect(CatalogSearch.search('hollow tile'), isNotEmpty);

    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: SearchServicesScreen())));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'unlisted odd job');
    await tester.pumpAndSettle();
    expect(find.text("Can't find your exact issue? Book a ₹99 Trade Inspection."), findsOneWidget);

    // 5. HQ UPI QR Sign-off screen
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(home: HqUpiQrScreen(booking: kDefaultSeedBookings.first)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('sahyak.hq@okaxis'), findsOneWidget);
    expect(find.text('Confirm UPI · ₹748'), findsOneWidget);
  });
}

class _MemoryCustomerRepo implements CustomerRepository {
  int savedCartCount = 0;
  int savedBookingsCount = 0;
  List<CartLineItem> _cart = const [];
  final List<ActiveBookingSpec> _bookings = const [];
  List<SavedAddressSpec> _addresses = kDefaultSavedAddresses;

  @override
  Future<List<CartLineItem>> loadCart() async => _cart;

  @override
  Future<void> saveCart(List<CartLineItem> items) async {
    savedCartCount++;
    _cart = items;
  }

  @override
  Future<List<ActiveBookingSpec>> loadBookings() async => _bookings;

  @override
  Future<void> saveBooking(ActiveBookingSpec booking) async {
    savedBookingsCount++;
  }

  @override
  Future<void> replaceBooking(String oldBookingId, ActiveBookingSpec updated) async {}

  @override
  Future<List<SavedAddressSpec>> loadAddresses() async => _addresses;

  @override
  Future<void> saveAddresses(List<SavedAddressSpec> addresses) async {
    _addresses = addresses;
  }

  final Map<String, int> _ratings = {};

  @override
  Future<Map<String, int>> loadRatings() async => Map<String, int>.from(_ratings);

  @override
  Future<void> saveRating(String invoiceNumber, int stars) async {
    _ratings[invoiceNumber] = stars;
  }
}
