import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/main.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';
import 'package:sahyak_customer/ui/widgets/theme_chooser_card.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    AppTheme.brandNotifier.value = SahyakBrandTheme.black;
  });

  tearDown(() async {
    SharedPreferences.setMockInitialValues({});
    AppTheme.brandNotifier.value = SahyakBrandTheme.black;
  });

  test('Default Obsidian Black tokens & all Black/Blue/Amber uniform assets are bundled', () async {
    TestWidgetsFlutterBinding.ensureInitialized();

    expect(AppTheme.brand, SahyakBrandTheme.black);
    expect(AppTheme.isBlack, isTrue);
    expect(AppTheme.primary, const Color(0xFF18181B));
    expect(AppTheme.primaryDark, const Color(0xFF09090B));
    expect(AppTheme.primaryLight, const Color(0xFFE4E4E7));
    expect(AppTheme.primarySoft, const Color(0xFFF4F4F5));

    // Non-uniform hero photos stay untouched across all themes
    expect(AppTheme.resolveAsset('assets/images/solar_rooftop_hero.png'), 'assets/images/solar_rooftop_hero.png');
    expect(AppTheme.resolveAsset('assets/images/facility_chiller.jpg'), 'assets/images/facility_chiller.jpg');

    const heroPaths = [
      'assets/images/plumbing_service.jpg',
      'assets/images/electrician_service.jpg',
      'assets/images/carpenter_service.jpg',
      'assets/images/masonry_work.jpg',
      'assets/images/pro_ramesh_sharma.jpg',
    ];

    for (final theme in SahyakBrandTheme.values) {
      AppTheme.brandNotifier.value = theme;
      for (final p in heroPaths) {
        final resolved = AppTheme.resolveAsset(p);
        final data = await rootBundle.load(resolved);
        expect(data.lengthInBytes, greaterThan(1000), reason: 'Missing $theme asset $resolved');
      }
      for (final cat in kAllCategories) {
        for (final sub in cat.subCategories) {
          final resolved = AppTheme.resolveAsset(sub.imageAsset);
          final data = await rootBundle.load(resolved);
          expect(data.lengthInBytes, greaterThan(1000), reason: 'Missing $theme service $resolved');
        }
      }
      for (final srv in kAllServices) {
        final resolved = AppTheme.resolveAsset(srv.imageAsset);
        final data = await rootBundle.load(resolved);
        expect(data.lengthInBytes, greaterThan(1000), reason: 'Missing $theme SKU $resolved');
      }
    }
  });

  test('AppTheme.initBrand restores Black, Blue & Amber preferences and defaults to Black', () async {
    SharedPreferences.setMockInitialValues({'sahyak_brand_theme': 'blue'});
    await AppTheme.initBrand();
    expect(AppTheme.brand, SahyakBrandTheme.blue);
    expect(AppTheme.primary, const Color(0xFF2563EB));
    expect(AppTheme.resolveAsset('assets/images/plumbing_service.jpg'), 'assets/images/blue/plumbing_service.jpg');

    SharedPreferences.setMockInitialValues({'sahyak_brand_theme': 'amber'});
    await AppTheme.initBrand();
    expect(AppTheme.brand, SahyakBrandTheme.amber);
    expect(AppTheme.primary, const Color(0xFFD97706));
    expect(AppTheme.resolveAsset('assets/images/plumbing_service.jpg'), 'assets/images/plumbing_service.jpg');

    SharedPreferences.setMockInitialValues({});
    await AppTheme.initBrand();
    expect(AppTheme.brand, SahyakBrandTheme.black);
    expect(AppTheme.primary, const Color(0xFF18181B));
    expect(AppTheme.resolveAsset('assets/images/plumbing_service.jpg'), 'assets/images/black/plumbing_service.jpg');
  });

  testWidgets('Profile ThemeChooserCard switches live across Black, Blue, and Amber themes',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const ProviderScope(child: SahyakCustomerApp()));
    await tester.pumpAndSettle();

    List<String> assetNames() => tester.widgetList<Image>(find.byType(Image)).map((w) {
          final p = w.image;
          final asset = (p is ResizeImage ? p.imageProvider : p) as AssetImage;
          return asset.assetName;
        }).toList();

    // Home boots in Obsidian Black with black-uniformed hero assets
    expect(assetNames().any((n) => n.startsWith('assets/images/black/')), isTrue);

    // Navigate to Profile tab & verify 3-way ThemeChooserCard
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.byType(ThemeChooserCard), findsOneWidget);
    expect(find.text('OBSIDIAN BLACK'), findsOneWidget);
    expect(find.text('Black'), findsOneWidget);
    expect(find.text('Blue'), findsOneWidget);
    expect(find.text('Amber'), findsOneWidget);

    // Switch live to Men in Blue
    await tester.tap(find.byKey(const ValueKey<String>('theme_option_blue')));
    await tester.pumpAndSettle();
    expect(AppTheme.brand, SahyakBrandTheme.blue);
    expect(AppTheme.primary, const Color(0xFF2563EB));
    expect(find.text('MEN IN BLUE'), findsOneWidget);

    await tester.tap(find.text('Sahyak'));
    await tester.pumpAndSettle();
    expect(assetNames().any((n) => n.startsWith('assets/images/blue/')), isTrue);

    // Switch live to Classic Amber
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('theme_option_amber')));
    await tester.pumpAndSettle();
    expect(AppTheme.brand, SahyakBrandTheme.amber);
    expect(AppTheme.primary, const Color(0xFFD97706));
    expect(find.text('CLASSIC AMBER'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('sahyak_brand_theme'), 'amber');

    await tester.tap(find.text('Sahyak'));
    await tester.pumpAndSettle();
    final amberAssets = assetNames();
    expect(amberAssets.any((n) => n.startsWith('assets/images/blue/')), isFalse);
    expect(amberAssets.any((n) => n.startsWith('assets/images/black/')), isFalse);
    expect(amberAssets.any((n) => n == 'assets/images/plumbing_service.jpg'), isTrue);

    // Switch back to Obsidian Black default
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('theme_option_black')));
    await tester.pumpAndSettle();
    expect(AppTheme.brand, SahyakBrandTheme.black);
    expect(find.text('OBSIDIAN BLACK'), findsOneWidget);
  });

  testWidgets('SahyakThemedPainter captures Black/Blue/Amber updates for CustomPaint repaints',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(builder: (_) => SahyakIcons.serviceBag(size: 28)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final themedPaintFinder =
        find.byWidgetPredicate((w) => w is CustomPaint && w.painter is SahyakThemedPainter);
    var customPaint = tester.widget<CustomPaint>(themedPaintFinder.first);
    expect((customPaint.painter! as SahyakThemedPainter).brand, SahyakBrandTheme.black);

    await AppTheme.setBrand(SahyakBrandTheme.blue);
    await tester.pumpAndSettle();
    customPaint = tester.widget<CustomPaint>(themedPaintFinder.first);
    expect((customPaint.painter! as SahyakThemedPainter).brand, SahyakBrandTheme.blue);

    await AppTheme.setBrand(SahyakBrandTheme.amber);
    await tester.pumpAndSettle();
    customPaint = tester.widget<CustomPaint>(themedPaintFinder.first);
    expect((customPaint.painter! as SahyakThemedPainter).brand, SahyakBrandTheme.amber);
  });
}
