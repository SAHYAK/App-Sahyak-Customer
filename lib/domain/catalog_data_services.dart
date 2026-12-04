import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// Prime service SKU catalog focused on Plumbing, Electrician, Carpenter & Masonry Work.
/// Pure Dart: zero Flutter/storage imports.
const List<String> kTrendingSearchTags = [
  'Plumbing',
  'Pipe Leak Fix',
  'Electrician',
  'MCB Repair',
  'Carpenter',
  'Masonry Work',
  'Tile Grouting',
];

const List<ServiceItemSpec> kAllServices = [
  // 1. PLUMBING
  ServiceItemSpec(
    id: 'srv_plumb_tap',
    categoryId: 'plumbing',
    subCategoryId: 'plumb_tap',
    title: 'Sink Mixer & Tap Replacement',
    price: 299,
    originalPrice: 399,
    rating: 4.9,
    durationLabel: '35min',
    imageAsset: 'assets/images/plumbing_service.jpg',
    description:
        'Clean installation of kitchen sink mixer, health faucet, or quarter-turn angle cock with pressure-tested PTFE seal.',
    bullets: [
      'Old rusted tap disassembly & thread clean',
      'Zero-drip water pressure test · 30-Day warranty',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_plumb_leak',
    categoryId: 'plumbing',
    subCategoryId: 'plumb_leak',
    title: 'Concealed Pipe Leak & Elbow Fix',
    price: 449,
    originalPrice: 599,
    rating: 4.9,
    durationLabel: '50min',
    imageAsset: 'assets/images/plumbing_service.jpg',
    description:
        'Acoustic pinpointing and CPVC/UPVC joint solvent welding for wall dampness and under-sink leaks.',
    bullets: [
      'Line pressure isolation & joint seal check',
      '30-Day rework protection guarantee',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_plumb_pump',
    categoryId: 'plumbing',
    subCategoryId: 'plumb_pump',
    title: 'Booster Pump & Tank Float Service',
    price: 599,
    rating: 4.8,
    durationLabel: '45min',
    imageAsset: 'assets/images/plumbing_service.jpg',
    description:
        'Automatic pressure switch calibration, impeller air-bleed, and overhead tank brass float valve alignment.',
    bullets: [
      'Pressure cut-off gauge verification',
      'Non-return valve inspection included',
    ],
  ),

  // 2. ELECTRICIAN
  ServiceItemSpec(
    id: 'srv_elec_mcb',
    categoryId: 'electrician',
    subCategoryId: 'elec_mcb',
    title: 'MCB Single Pole Swap & Trip Check',
    price: 249,
    originalPrice: 349,
    rating: 4.9,
    durationLabel: '30min',
    imageAsset: 'assets/images/electrician_service.jpg',
    description:
        'Safe isolator shutdown, burnt MCB replacement, and earth-leakage load continuity test.',
    bullets: [
      'Distribution box thermal hotspot check',
      'Genuine ISI terminal tightening',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_elec_switch',
    categoryId: 'electrician',
    subCategoryId: 'elec_switch',
    title: '16A Heavy Power Socket & Switch',
    price: 199,
    rating: 4.8,
    durationLabel: '30min',
    imageAsset: 'assets/images/electrician_service.jpg',
    description:
        'Modular plate & heavy-load 16A socket replacement for geyser, microwave, or water pump.',
    bullets: [
      'Phase-neutral polarity & earthing verify',
      'Heat-shrink sleeve insulation',
    ],
  ),
  ServiceItemSpec(
    id: 'srv_elec_fan',
    categoryId: 'electrician',
    subCategoryId: 'elec_fan',
    title: 'Ceiling Fan & Regulator Setup',
    price: 299,
    rating: 4.8,
    durationLabel: '35min',
    imageAsset: 'assets/images/electrician_service.jpg',
    description:
        'Balanced downrod installation, capacitor health check, and step-dimmer regulator wiring.',
    bullets: [
      'Safety shackle pin & canopy lock',
      'Noise-free speed calibration',
    ],
  ),

  // 3. CARPENTER
  ServiceItemSpec(
    id: 'srv_carp_cupboard',
    categoryId: 'carpenter',
    subCategoryId: 'carp_cupboard',
    title: 'Cupboard Hinge & Channel Repair',
    price: 299,
    originalPrice: 399,
    rating: 4.8,
    durationLabel: '45min',
    imageAsset: 'assets/images/carpenter_service.jpg',
    description:
        'Soft-close hydraulic hinge adjustment and telescopic drawer channel alignment for wardrobes and modular cabinets.',
    bullets: [
      'Level plumb check on cabinet shutters',
      'Clean sawdust sweep after work',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_carp_door',
    categoryId: 'carpenter',
    subCategoryId: 'carp_door',
    title: 'Main Door Mortise Lock & Handle Fix',
    price: 449,
    rating: 4.8,
    durationLabel: '50min',
    imageAsset: 'assets/images/carpenter_service.jpg',
    description:
        'Precision chisel mortise lock housing, latch strike plate alignment, and tight brass aldrop installation.',
    bullets: [
      'Smooth key & deadbolt action test',
      'Door edge shaving if swollen',
    ],
  ),

  // 4. MASONRY WORK
  ServiceItemSpec(
    id: 'srv_mas_tile',
    categoryId: 'masonry',
    subCategoryId: 'mas_tile',
    title: 'Tile Replacement & Epoxy Grouting',
    price: 799,
    originalPrice: 999,
    rating: 4.9,
    durationLabel: '75min',
    imageAsset: 'assets/images/masonry_work.jpg',
    description:
        'Loose or cracked floor/wall tile chiseling, notched-trowel polymer adhesive bed, and spirit-level alignment.',
    bullets: [
      'Stain-proof waterproof epoxy joint fill',
      'Slope check toward floor trap drain',
    ],
    isNew: true,
  ),
  ServiceItemSpec(
    id: 'srv_mas_plaster',
    categoryId: 'masonry',
    subCategoryId: 'mas_plaster',
    title: 'Wall Crack Plaster & Cement Patch',
    price: 499,
    rating: 4.8,
    durationLabel: '60min',
    imageAsset: 'assets/images/masonry_work.jpg',
    description:
        'V-groove opening of hairline or damp wall cracks filled with polymer-modified sand-cement mortar.',
    bullets: [
      'Smooth float finish ready for putty/paint',
      'Minimal dust containment drop-sheet',
    ],
  ),
  ServiceItemSpec(
    id: 'srv_mas_waterproof',
    categoryId: 'masonry',
    subCategoryId: 'mas_waterproof',
    title: 'Bathroom Joint Waterproof Seal',
    price: 1199,
    rating: 4.9,
    durationLabel: '90min',
    imageAsset: 'assets/images/masonry_work.jpg',
    description:
        'Seepage arrest around nahani traps, tile corners, and wall-floor skirtings using chemical sealant.',
    bullets: [
      '2-coat elastomeric barrier around drains',
      '30-Day leakage rework guarantee',
    ],
  ),

  // PRIME ADD-ONS
  ServiceItemSpec(
    id: 'srv_addon_ptfe',
    categoryId: 'plumbing',
    subCategoryId: 'plumb_tap',
    title: 'Add-on: Valve & Washer Seal Kit',
    price: 129,
    rating: 4.8,
    durationLabel: '15min',
    imageAsset: 'assets/images/plumbing_service.jpg',
    description: 'Includes high-density PTFE tape, brass nipple & silicone gasket rings.',
    isAddon: true,
  ),
  ServiceItemSpec(
    id: 'srv_addon_earthing',
    categoryId: 'electrician',
    subCategoryId: 'elec_consult',
    title: 'Add-on: Earthing Continuity Test',
    price: 149,
    rating: 4.8,
    durationLabel: '15min',
    imageAsset: 'assets/images/electrician_service.jpg',
    description: 'Digital clamp & socket earth voltage verification across rooms.',
    isAddon: true,
  ),
  ServiceItemSpec(
    id: 'srv_addon_grout',
    categoryId: 'masonry',
    subCategoryId: 'mas_waterproof',
    title: 'Add-on: Anti-Fungal Grout Seal',
    price: 249,
    rating: 4.8,
    durationLabel: '20min',
    imageAsset: 'assets/images/masonry_work.jpg',
    description: 'Quick waterproof polymer grout seal around washbasin & kitchen sink edges.',
    isAddon: true,
  ),
];

const List<PreferredSathiSpec> kDefaultPreferredSathis = [
  PreferredSathiSpec(
    id: 'pro_ramesh',
    name: 'Ramesh Sharma',
    specialty: 'Master Plumber & Pumps',
    jobsCompleted: 420,
    rating: 4.9,
    photoAsset: 'assets/images/technician_profile.jpg',
  ),
  PreferredSathiSpec(
    id: 'pro_rajesh',
    name: 'Rajesh Kumar',
    specialty: 'Carpenter & Woodwork',
    jobsCompleted: 156,
    rating: 4.8,
    photoAsset: 'assets/images/technician_profile.jpg',
  ),
  PreferredSathiSpec(
    id: 'pro_sanjay',
    name: 'Sanjay Verma',
    specialty: 'Electrician & MCB Panels',
    jobsCompleted: 312,
    rating: 4.8,
    photoAsset: 'assets/images/technician_profile.jpg',
  ),
  PreferredSathiSpec(
    id: 'pro_mahesh',
    name: 'Mahesh Yadav',
    specialty: 'Senior Mason & Tiling',
    jobsCompleted: 284,
    rating: 4.9,
    photoAsset: 'assets/images/technician_profile.jpg',
  ),
];

List<CartLineItem> get kDefaultSeedCart => [
      CartLineItem(service: kAllServices[0], quantity: 1),
      CartLineItem(service: kAllServices[3], quantity: 1),
      CartLineItem(service: kAllServices[6], quantity: 1),
    ];

const List<ActiveBookingSpec> kDefaultSeedBookings = [
  ActiveBookingSpec(
    bookingId: 'BK-90482',
    serviceSummary: 'Concealed Pipe Leak & Tap Swap',
    scheduledDate: 'Today, 04 Dec',
    preferredTime: '10:00 AM - 12:00 PM',
    address: 'Flat A-402, Gokul Horizon CHS, Bolinj, Virar West · 401303',
    proName: 'Ramesh Sharma',
    proMeta: 'Master Plumber · 420+ work · 4.9 rating',
    paymentMethod: 'Pay after service (HQ UPI QR)',
    totalAmount: 748,
    itemCount: 2,
    startOtp: '8341',
    status: 'Arriving in 18 min',
  ),
];
