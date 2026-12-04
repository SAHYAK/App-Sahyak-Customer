import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// High-frequency Indian residential SKUs & Carpentry add-on merged into [kAllServices].
/// Pure Dart: zero Flutter or storage imports.
const List<ServiceItemSpec> kExtendedTradeServices = [
  ServiceItemSpec(
    id: 'srv_plumb_toilet',
    categoryId: 'plumbing',
    subCategoryId: 'plumb_toilet',
    title: 'Western Toilet Flush & Jet Spray Repair',
    price: 349,
    originalPrice: 449,
    rating: 4.9,
    durationLabel: '40min',
    imageAsset: 'assets/images/services/plumbing_drainage_valve_seal.jpg',
    description:
        'Cistern siphon/syphon kit overhaul, seat hinge tightening, and leak-free health faucet jet spray replacement.',
    bullets: [
      'Dual-flush mechanism & washer calibration',
      'Zero-drip water pressure test & seal check',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_plumb_geyser',
    categoryId: 'plumbing',
    subCategoryId: 'plumb_geyser',
    title: 'Geyser & Washer Inlet Fitting',
    price: 299,
    originalPrice: 399,
    rating: 4.8,
    durationLabel: '35min',
    imageAsset: 'assets/images/services/plumbing_concealed_pipe_leak.jpg',
    description:
        'Hot/cold braided flex hose connection, NRV safety valve fitment, and washing machine inlet/outlet tap setup.',
    bullets: [
      'Non-return safety valve & thread seal check',
      'Backflow & joint drip inspection',
    ],
  ),
  ServiceItemSpec(
    id: 'srv_elec_lights',
    categoryId: 'electrician',
    subCategoryId: 'elec_lights',
    title: 'LED Tube, Wall Light & Chandelier Fit',
    price: 249,
    originalPrice: 349,
    rating: 4.8,
    durationLabel: '30min',
    imageAsset: 'assets/images/services/electrician_ceiling_fan.jpg',
    description:
        'Concealed ceiling anchor mounting, driver box wiring, and level installation for LED battens, mirror lights, or chandeliers.',
    bullets: [
      'Safe neutral/earth polarity check',
      'Vibration-free ceiling anchor torque check',
    ],
  ),
  ServiceItemSpec(
    id: 'srv_elec_exhaust',
    categoryId: 'electrician',
    subCategoryId: 'elec_exhaust',
    title: 'Exhaust Fan & Geyser Power Point',
    price: 299,
    originalPrice: 399,
    rating: 4.9,
    durationLabel: '35min',
    imageAsset: 'assets/images/services/electrician_switch_socket.jpg',
    description:
        'Kitchen/bathroom exhaust mounting with 16A heavy-duty geyser/stabilizer power point and thermal cutoff wiring.',
    bullets: [
      'Heavy-gauge copper wire termination',
      'Dedicated earth leakage continuity test',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_carp_drill',
    categoryId: 'carpenter',
    subCategoryId: 'carp_drill',
    title: 'Drill & Hang (TV Mount, Mirror, Rod)',
    price: 299,
    originalPrice: 399,
    rating: 4.9,
    durationLabel: '40min',
    imageAsset: 'assets/images/services/carpenter_shelf_curtain_mount.jpg',
    description:
        'Spirit-level hammer drilling in concrete/tile walls for TV brackets, heavy mirrors, curtain rods, and bath hardware.',
    bullets: [
      'Fischer nylon wall-plug anchors included',
      'Clean vacuum/sweep of drill dust',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_carp_window',
    categoryId: 'carpenter',
    subCategoryId: 'carp_window',
    title: 'Sliding Window Track & Mesh Repair',
    price: 349,
    originalPrice: 449,
    rating: 4.8,
    durationLabel: '45min',
    imageAsset: 'assets/images/services/carpenter_door_alignment_stopper.jpg',
    description:
        'Jammed aluminium/wooden sliding track degreasing, bottom roller replacement, and pleated mosquito mesh frame fitting.',
    bullets: [
      'Smooth glide wheel & stopper alignment',
      'Sill channel debris clearing included',
    ],
  ),
  ServiceItemSpec(
    id: 'srv_mas_hollow_tile',
    categoryId: 'masonry',
    subCategoryId: 'mas_hollow_tile',
    title: 'Popped / Hollow Tile Fix (1-4 Tiles)',
    price: 599,
    originalPrice: 749,
    rating: 4.9,
    durationLabel: '65min',
    imageAsset: 'assets/images/services/masonry_tile_marble_laying.jpg',
    description:
        'Careful lifting of loose or buckled floor/wall tiles without cracking adjacent slabs, polymer adhesive bed & epoxy grouting.',
    bullets: [
      'Hollow-sound void filling under tiles',
      'Level match to existing flooring slope',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_mas_sink_mount',
    categoryId: 'masonry',
    subCategoryId: 'mas_sink_mount',
    title: 'Washbasin & Sink Re-Mount + Silicone Seal',
    price: 499,
    originalPrice: 649,
    rating: 4.9,
    durationLabel: '50min',
    imageAsset: 'assets/images/services/masonry_granite_countertop.jpg',
    description:
        'Loose ceramic washbasin bracket anchoring, kitchen granite sink seating, and mould-resistant sanitary silicone gap seal.',
    bullets: [
      'Rust-proof anchor bolts & bracket leveling',
      'Watertight anti-fungal silicone bead seal',
    ],
  ),
  ServiceItemSpec(
    id: 'srv_addon_hinge',
    categoryId: 'carpenter',
    subCategoryId: 'carp_cupboard',
    title: 'Add-on: Hydraulic Hinge & Magnet Pair',
    price: 199,
    rating: 4.8,
    durationLabel: '15min',
    imageAsset: 'assets/images/services/carpenter_cupboard_hinge_channel.jpg',
    description: 'Includes heavy-duty soft-close hinge calibration and wardrobe magnet catch alignment.',
    isAddon: true,
  ),
];
