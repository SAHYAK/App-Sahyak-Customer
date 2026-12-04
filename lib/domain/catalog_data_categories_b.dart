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
    categoryCount: 8,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'carp_consult', title: 'Woodwork Visit', imageAsset: 'assets/images/services/carpenter_woodwork_inspection.jpg'),
      SubCategorySpec(id: 'carp_cupboard', title: 'Cupboard & Hinges', imageAsset: 'assets/images/services/carpenter_cupboard_hinge_channel.jpg'),
      SubCategorySpec(id: 'carp_door', title: 'Door & Lock Fitting', imageAsset: 'assets/images/services/carpenter_door_lock_handle.jpg'),
      SubCategorySpec(id: 'carp_furniture', title: 'Furniture Repair', imageAsset: 'assets/images/services/carpenter_bed_frame_repair.jpg'),
      SubCategorySpec(id: 'carp_kitchen', title: 'Kitchen Cabinets', imageAsset: 'assets/images/services/carpenter_door_alignment_stopper.jpg'),
      SubCategorySpec(id: 'carp_shelves', title: 'Shelves & Curtain Rod', imageAsset: 'assets/images/services/carpenter_shelf_curtain_mount.jpg'),
      SubCategorySpec(id: 'carp_drill', title: 'Drill & TV / Mirror Mount', imageAsset: 'assets/images/services/carpenter_shelf_curtain_mount.jpg'),
      SubCategorySpec(id: 'carp_window', title: 'Sliding Window & Mesh', imageAsset: 'assets/images/services/carpenter_door_alignment_stopper.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Carpentry Visit & Measurement', rateLabel: '₹99'),
      RateCardLine(itemName: 'Door Hinge / Magnet Catch Fix', rateLabel: '₹199'),
      RateCardLine(itemName: 'Drill & Hang (TV Mount, Mirror, Rod)', rateLabel: '₹299'),
      RateCardLine(itemName: 'Sliding Window Track & Mesh Fix', rateLabel: '₹349'),
      RateCardLine(itemName: 'Telescopic Drawer Channel Pair', rateLabel: '₹399'),
      RateCardLine(itemName: 'Main Door Mortise Lock Install', rateLabel: '₹449'),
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
    categoryCount: 8,
    hasRateCard: true,
    subCategories: [
      SubCategorySpec(id: 'mas_consult', title: 'Civil Site Inspection', imageAsset: 'assets/images/services/masonry_civil_site_inspection.jpg'),
      SubCategorySpec(id: 'mas_tile', title: 'Tile & Marble Laying', imageAsset: 'assets/images/services/masonry_tile_marble_laying.jpg'),
      SubCategorySpec(id: 'mas_waterproof', title: 'Bathroom Grout & Seal', imageAsset: 'assets/images/services/masonry_bathroom_grout_seal.jpg'),
      SubCategorySpec(id: 'mas_plaster', title: 'Wall Plaster & Cracks', imageAsset: 'assets/images/services/masonry_wall_crack_plastering.jpg'),
      SubCategorySpec(id: 'mas_brick', title: 'Brickwork & Chaukhat', imageAsset: 'assets/images/services/masonry_balcony_waterproofing.jpg'),
      SubCategorySpec(id: 'mas_granite', title: 'Kitchen Granite Work', imageAsset: 'assets/images/services/masonry_granite_countertop.jpg'),
      SubCategorySpec(id: 'mas_hollow_tile', title: 'Popped Tile Fix (1-4 Tiles)', imageAsset: 'assets/images/services/masonry_tile_marble_laying.jpg'),
      SubCategorySpec(id: 'mas_sink_mount', title: 'Basin & Sink Re-Mount', imageAsset: 'assets/images/services/masonry_granite_countertop.jpg'),
    ],
    rateCardLines: [
      RateCardLine(itemName: 'Civil & Seepage Inspection', rateLabel: '₹99'),
      RateCardLine(itemName: 'Washbasin / Sink Re-Mount & Seal', rateLabel: '₹499'),
      RateCardLine(itemName: 'Wall Crack Plaster & Cement Patch', rateLabel: '₹499'),
      RateCardLine(itemName: 'Popped / Hollow Single-Tile Fix', rateLabel: '₹599'),
      RateCardLine(itemName: 'Bathroom Epoxy Grout Waterproofing', rateLabel: '₹1,199'),
      RateCardLine(itemName: 'Kitchen Sink Granite Cut & Level', rateLabel: '₹1,299'),
    ],
  ),
];

final List<ServiceCategorySpec> kAllCategories = [
  ...kPrimaryCategoriesA,
  ...kPrimaryCategoriesB,
];
