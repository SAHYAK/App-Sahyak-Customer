import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// Prime Categories 1-2: Plumbing & Electrician.
/// Pure Dart: zero Flutter/storage imports.
const List<ServiceCategorySpec> kPrimaryCategoriesA = [
  ServiceCategorySpec(
    id: 'plumbing',
    title: 'Plumbing',
    tagline: 'Leaks, Taps & Tanks',
    iconKey: 'plumbing',
    bannerAsset: 'assets/images/plumbing_service.jpg',
    bannerTitle: 'Leak-Free Piping. Trusted Care.',
    bannerSubtitle:
        'Certified residential plumbers for tap & mixer swaps, concealed pipe leak repairs, drainage clearing, and booster pumps.',
    rating: 4.9,
    categoryCount: 6,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'plumb_consult', title: 'Leakage Inspection', imageAsset: 'assets/images/technician_profile.jpg'),
      SubCategorySpec(id: 'plumb_tap', title: 'Tap & Mixer Fitting', imageAsset: 'assets/images/plumbing_service.jpg'),
      SubCategorySpec(id: 'plumb_leak', title: 'Concealed Pipe Leak Fix', imageAsset: 'assets/images/plumbing_service.jpg'),
      SubCategorySpec(id: 'plumb_drain', title: 'Drain & Trap Unblock', imageAsset: 'assets/images/plumbing_service.jpg'),
      SubCategorySpec(id: 'plumb_pump', title: 'Pressure Pump Service', imageAsset: 'assets/images/plumbing_service.jpg'),
      SubCategorySpec(id: 'plumb_tank', title: 'Overhead Tank & Valve', imageAsset: 'assets/images/plumbing_service.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Plumbing Leak Diagnosis', rateLabel: '₹99'),
      RateCardLine(itemName: 'Brass Spindle / Tap Swap', rateLabel: '₹199'),
      RateCardLine(itemName: 'Kitchen Sink Mixer Installation', rateLabel: '₹349'),
      RateCardLine(itemName: 'Concealed Pipe Leak Acoustic Fix', rateLabel: '₹449'),
      RateCardLine(itemName: 'Booster Pump Seal & Bearing', rateLabel: '₹599'),
      RateCardLine(itemName: 'Overhead Tank Cleaning & Float Valve', rateLabel: '₹899'),
    ],
  ),
  ServiceCategorySpec(
    id: 'electrician',
    title: 'Electrician',
    tagline: 'MCB, Wiring & Fans',
    iconKey: 'electrician',
    bannerAsset: 'assets/images/electrician_service.jpg',
    bannerTitle: 'Safe Connections. Smart Solutions.',
    bannerSubtitle:
        'Expert Electricians for a Safer & Brighter Tomorrow. From MCB boards to house wiring, we power your home with care.',
    rating: 4.8,
    categoryCount: 6,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'elec_consult', title: 'Fault Inspection', imageAsset: 'assets/images/technician_profile.jpg'),
      SubCategorySpec(id: 'elec_mcb', title: 'MCB Replacement', imageAsset: 'assets/images/electrician_service.jpg'),
      SubCategorySpec(id: 'elec_switch', title: 'Switch & 16A Socket', imageAsset: 'assets/images/electrician_service.jpg'),
      SubCategorySpec(id: 'elec_wiring', title: 'House Rewiring', imageAsset: 'assets/images/electrician_service.jpg'),
      SubCategorySpec(id: 'elec_fan', title: 'Ceiling Fan & Regulator', imageAsset: 'assets/images/electrician_service.jpg'),
      SubCategorySpec(id: 'elec_inverter', title: 'Inverter & Stabilizer', imageAsset: 'assets/images/electrician_service.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Electrical Fault Inspection', rateLabel: '₹99'),
      RateCardLine(itemName: 'Modular Switch / 16A Socket', rateLabel: '₹149'),
      RateCardLine(itemName: 'Single Pole MCB Install / Swap', rateLabel: '₹249'),
      RateCardLine(itemName: 'Ceiling Fan Installation', rateLabel: '₹249'),
      RateCardLine(itemName: 'Switchboard Rewiring & Earthing', rateLabel: '₹499'),
      RateCardLine(itemName: 'Inverter Single Battery Setup', rateLabel: '₹499'),
    ],
  ),
];
