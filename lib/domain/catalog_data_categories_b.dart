import 'package:sahyak_customer/domain/catalog_data_categories.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// Prime Categories 3-4: Carpenter & Masonry Work.
/// Pure Dart: zero Flutter/storage imports.
const List<ServiceCategorySpec> kPrimaryCategoriesB = [
  ServiceCategorySpec(
    id: 'carpenter',
    title: 'Carpenter',
    tagline: 'Doors, Hinges & Locks',
    iconKey: 'carpenter',
    bannerAsset: 'assets/images/carpenter_service.jpg',
    bannerTitle: 'Crafted with Skill. Built to Last.',
    bannerSubtitle:
        'Precision carpentry for cupboard channels, wooden doors, mortise locks, modular kitchen fittings, and wall shelves.',
    rating: 4.8,
    categoryCount: 6,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'carp_consult', title: 'Woodwork Visit', imageAsset: 'assets/images/services/carpenter_woodwork_inspection.jpg'),
      SubCategorySpec(id: 'carp_cupboard', title: 'Cupboard & Hinges', imageAsset: 'assets/images/services/carpenter_cupboard_hinge_channel.jpg'),
      SubCategorySpec(id: 'carp_door', title: 'Door & Lock Fitting', imageAsset: 'assets/images/services/carpenter_door_lock_handle.jpg'),
      SubCategorySpec(id: 'carp_furniture', title: 'Furniture Repair', imageAsset: 'assets/images/services/carpenter_bed_frame_repair.jpg'),
      SubCategorySpec(id: 'carp_kitchen', title: 'Kitchen Cabinets', imageAsset: 'assets/images/services/carpenter_door_alignment_stopper.jpg'),
      SubCategorySpec(id: 'carp_shelves', title: 'Shelves & Curtain Rod', imageAsset: 'assets/images/services/carpenter_shelf_curtain_mount.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Carpentry Visit & Measurement', rateLabel: '₹99'),
      RateCardLine(itemName: 'Door Hinge / Magnet Catch Fix', rateLabel: '₹199'),
      RateCardLine(itemName: 'Soft-Close Cupboard Hinge Swap', rateLabel: '₹299'),
      RateCardLine(itemName: 'Main Door Mortise Lock Install', rateLabel: '₹449'),
      RateCardLine(itemName: 'Telescopic Drawer Channel Pair', rateLabel: '₹399'),
      RateCardLine(itemName: 'Wooden Door Planing & Alignment', rateLabel: '₹349'),
    ],
  ),
  ServiceCategorySpec(
    id: 'masonry',
    title: 'Masonry Work',
    tagline: 'Tiles, Plaster & Seal',
    iconKey: 'masonry',
    bannerAsset: 'assets/images/masonry_work.jpg',
    bannerTitle: 'Solid Brickwork. Seamless Finish.',
    bannerSubtitle:
        'Skilled residential masons for ceramic tile laying, wall crack plastering, bathroom waterproofing, and granite counters.',
    rating: 4.9,
    categoryCount: 6,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'mas_consult', title: 'Civil Site Inspection', imageAsset: 'assets/images/technician_profile.jpg'),
      SubCategorySpec(id: 'mas_tile', title: 'Tile & Marble Laying', imageAsset: 'assets/images/masonry_work.jpg'),
      SubCategorySpec(id: 'mas_waterproof', title: 'Bathroom Grout & Seal', imageAsset: 'assets/images/masonry_work.jpg'),
      SubCategorySpec(id: 'mas_plaster', title: 'Wall Plaster & Cracks', imageAsset: 'assets/images/masonry_work.jpg'),
      SubCategorySpec(id: 'mas_brick', title: 'Brickwork & Chaukhat', imageAsset: 'assets/images/masonry_work.jpg'),
      SubCategorySpec(id: 'mas_granite', title: 'Kitchen Granite Work', imageAsset: 'assets/images/masonry_work.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Civil & Seepage Inspection', rateLabel: '₹149'),
      RateCardLine(itemName: 'Wall Crack Plaster & Cement Patch', rateLabel: '₹499'),
      RateCardLine(itemName: 'Door Frame Chaukhat Masonry Fix', rateLabel: '₹599'),
      RateCardLine(itemName: 'Floor / Wall Tile Replacement (4 Tiles)', rateLabel: '₹799'),
      RateCardLine(itemName: 'Bathroom Epoxy Grout Waterproofing', rateLabel: '₹1,199'),
      RateCardLine(itemName: 'Kitchen Sink Granite Cut & Level', rateLabel: '₹1,299'),
    ],
  ),
];

final List<ServiceCategorySpec> kAllCategories = [
  ...kPrimaryCategoriesA,
  ...kPrimaryCategoriesB,
];
