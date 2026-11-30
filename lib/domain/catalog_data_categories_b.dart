import 'package:sahyak_customer/domain/catalog_data_categories.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// Categories 6-10 cloned accurately from Chayan-Karo catalog benchmarks.
/// Pure Dart: zero Flutter/storage imports.
const List<ServiceCategorySpec> kPrimaryCategoriesB = [
  ServiceCategorySpec(
    id: 'appliance_repair',
    title: 'Home Appliance Repair',
    iconKey: 'appliance',
    bannerAsset: 'assets/images/appliance_repair.jpg',
    bannerTitle: 'Home Appliances Repair & Service',
    bannerSubtitle:
        'Get expert repair and service for all your home appliances. Reliable professionals, quick service, and peace of mind.',
    rating: 4.8,
    categoryCount: 8,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'app_consult', title: 'Consultation', imageAsset: 'assets/images/technician_profile.jpg'),
      SubCategorySpec(id: 'app_ro', title: 'Water Purifier / RO', imageAsset: 'assets/images/appliance_repair.jpg'),
      SubCategorySpec(id: 'app_chimney', title: 'Chimney', imageAsset: 'assets/images/appliance_repair.jpg'),
      SubCategorySpec(id: 'app_microwave', title: 'Microwave Oven', imageAsset: 'assets/images/appliance_repair.jpg'),
      SubCategorySpec(id: 'app_washer', title: 'Washing Machine', imageAsset: 'assets/images/appliance_repair.jpg'),
      SubCategorySpec(id: 'app_fridge', title: 'Refrigerator', imageAsset: 'assets/images/appliance_repair.jpg'),
      SubCategorySpec(id: 'app_tv', title: 'Television', imageAsset: 'assets/images/appliance_repair.jpg'),
      SubCategorySpec(id: 'app_geyser', title: 'Geyser', imageAsset: 'assets/images/appliance_repair.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Appliance Fault Checkup', rateLabel: '₹149'),
      RateCardLine(itemName: 'RO 4-Stage Filter Service', rateLabel: '₹650'),
      RateCardLine(itemName: 'Front-Load Drain Pump Fix', rateLabel: '₹950'),
      RateCardLine(itemName: 'Refrigerator Thermostat Swap', rateLabel: '₹799'),
      RateCardLine(itemName: 'Chimney Motor Deep Degrease', rateLabel: '₹899'),
    ],
  ),
  ServiceCategorySpec(
    id: 'solar_epc',
    title: 'Solar Panel Installation',
    iconKey: 'solar',
    bannerAsset: 'assets/images/solar_rooftop_hero.png',
    bannerTitle: 'PM Surya Ghar Rooftop Solar',
    bannerSubtitle:
        'Turnkey solar EPC installation with up to ₹78,000 Govt DBT subsidy, net metering paperwork, and 5-year preventive cleaning.',
    rating: 4.9,
    categoryCount: 6,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'sol_survey', title: 'Site Consultation', imageAsset: 'assets/images/solar_rooftop_hero.png'),
      SubCategorySpec(id: 'sol_3kw', title: '3 kW Home Kit', imageAsset: 'assets/images/solar_rooftop_hero.png'),
      SubCategorySpec(id: 'sol_5kw', title: '5 kW Villa Setup', imageAsset: 'assets/images/solar_rooftop_hero.png'),
      SubCategorySpec(id: 'sol_society', title: 'Society Common Meter', imageAsset: 'assets/images/facility_chiller.jpg'),
      SubCategorySpec(id: 'sol_clean', title: 'Panel Jet Wash', imageAsset: 'assets/images/solar_rooftop_hero.png'),
      SubCategorySpec(id: 'sol_netmeter', title: 'Discom Net Metering', imageAsset: 'assets/images/solar_rooftop_hero.png'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Rooftop Shadow & Load Survey', rateLabel: '₹0 Free'),
      RateCardLine(itemName: 'Solar Panel Deep Wash (Up to 10 Panels)', rateLabel: '₹599'),
      RateCardLine(itemName: '3 kW On-Grid Turnkey (Before ₹78k Subsidy)', rateLabel: '₹1,85,000'),
      RateCardLine(itemName: '5 kW Mono-PERC Hybrid System', rateLabel: '₹2,95,000'),
    ],
  ),
  ServiceCategorySpec(
    id: 'carpenter',
    title: 'Carpenter',
    iconKey: 'carpenter',
    bannerAsset: 'assets/images/carpenter_service.jpg',
    bannerTitle: 'Crafted with Skill. Built to Last.',
    bannerSubtitle:
        'Expert Carpentry Services for Beautiful & Durable Spaces. From custom furniture to woodwork solutions — precision, punctuality, perfection.',
    rating: 4.8,
    categoryCount: 8,
    hasRateCard: false,
    subCategories: [
      SubCategorySpec(id: 'carp_consult', title: 'Consultation', imageAsset: 'assets/images/technician_profile.jpg'),
      SubCategorySpec(id: 'carp_hanger', title: 'Clothes Hanger', imageAsset: 'assets/images/carpenter_service.jpg'),
      SubCategorySpec(id: 'carp_cupboard', title: 'Cupboard & Drawer', imageAsset: 'assets/images/carpenter_service.jpg'),
      SubCategorySpec(id: 'carp_furniture', title: 'Furniture Repair', imageAsset: 'assets/images/carpenter_service.jpg'),
      SubCategorySpec(id: 'carp_kitchen', title: 'Kitchen Fittings', imageAsset: 'assets/images/carpenter_service.jpg'),
      SubCategorySpec(id: 'carp_shelves', title: 'Shelves & Decor', imageAsset: 'assets/images/carpenter_service.jpg'),
      SubCategorySpec(id: 'carp_door', title: 'Wooden Door', imageAsset: 'assets/images/carpenter_service.jpg'),
      SubCategorySpec(id: 'carp_window', title: 'Window & Curtain', imageAsset: 'assets/images/carpenter_service.jpg'),
    ],
  ),
  ServiceCategorySpec(
    id: 'pest_control',
    title: 'Pest Control',
    iconKey: 'pest',
    bannerAsset: 'assets/images/pest_control_service.jpg',
    bannerTitle: 'Odorless Shield. Germ-Free Home.',
    bannerSubtitle:
        'Govt-approved herbal gel & residual spray treatment targeting cockroaches, ants, termites, and bedbugs safely for kids and pets.',
    rating: 4.8,
    categoryCount: 6,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'pest_cockroach', title: 'Cockroach & Ant Control', imageAsset: 'assets/images/pest_control_service.jpg'),
      SubCategorySpec(id: 'pest_termite', title: 'Termite Shield Drill', imageAsset: 'assets/images/pest_control_service.jpg'),
      SubCategorySpec(id: 'pest_bedbug', title: 'Bedbug 2-Visit Treatment', imageAsset: 'assets/images/pest_control_service.jpg'),
      SubCategorySpec(id: 'pest_mosquito', title: 'Mosquito Fog & Larvicide', imageAsset: 'assets/images/pest_control_service.jpg'),
      SubCategorySpec(id: 'pest_rodent', title: 'Rodent Entry Seal', imageAsset: 'assets/images/pest_control_service.jpg'),
      SubCategorySpec(id: 'pest_fullhome', title: 'Full Home Combo (2BHK)', imageAsset: 'assets/images/pest_control_service.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Kitchen Cockroach Gel + Spray', rateLabel: '₹599'),
      RateCardLine(itemName: '1 BHK General Pest Control', rateLabel: '₹899'),
      RateCardLine(itemName: '2 BHK General + Kitchen Pack', rateLabel: '₹1,199'),
      RateCardLine(itemName: 'Anti-Termite Drill Warranty (1 Yr)', rateLabel: '₹2,999'),
    ],
  ),
  ServiceCategorySpec(
    id: 'caretaker',
    title: 'Caretaker',
    iconKey: 'caretaker',
    bannerAsset: 'assets/images/caretaker_service.jpg',
    bannerTitle: 'Trusted Care. At Your Doorstep.',
    bannerSubtitle:
        'Background & police-verified home care assistants, senior mobility support, and post-hospitalization attendants.',
    rating: 4.9,
    categoryCount: 5,
    hasRateCard: false,
    subCategories: [
      SubCategorySpec(id: 'care_elder', title: 'Senior Companion Care', imageAsset: 'assets/images/caretaker_service.jpg'),
      SubCategorySpec(id: 'care_patient', title: 'Post-Op Home Recovery', imageAsset: 'assets/images/caretaker_service.jpg'),
      SubCategorySpec(id: 'care_night', title: '12-Hour Day / Night Shift', imageAsset: 'assets/images/caretaker_service.jpg'),
      SubCategorySpec(id: 'care_vitals', title: 'BP & Medication Assist', imageAsset: 'assets/images/caretaker_service.jpg'),
      SubCategorySpec(id: 'care_fullmonth', title: 'Monthly Home Attendant', imageAsset: 'assets/images/caretaker_service.jpg'),
    ],
  ),
];

final List<ServiceCategorySpec> kAllCategories = [
  ...kPrimaryCategoriesA,
  ...kPrimaryCategoriesB,
];
