// Pure Dart SavedAddressSpec model & defaults for App-Sahyak-Customer.
// Zero Flutter, zero storage dependencies.

class SavedAddressSpec {
  final String id;
  final String tag;
  final String street;
  final String area;
  final String cityPincode;
  final String phone;
  final bool isDefault;

  const SavedAddressSpec({
    required this.id,
    required this.tag,
    required this.street,
    required this.area,
    required this.cityPincode,
    required this.phone,
    this.isDefault = false,
  });

  String get fullLine => '$street, $area, $cityPincode';

  SavedAddressSpec copyWith({bool? isDefault}) {
    return SavedAddressSpec(
      id: id,
      tag: tag,
      street: street,
      area: area,
      cityPincode: cityPincode,
      phone: phone,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

const List<SavedAddressSpec> kDefaultSavedAddresses = [
  SavedAddressSpec(
    id: 'ADDR-1',
    tag: 'Home',
    street: 'Flat A-402, Gokul Horizon CHS',
    area: 'Near D-Mart, Bolinj Road',
    cityPincode: 'Virar West, Palghar · 401303',
    phone: '+91 98765 43210',
    isDefault: true,
  ),
  SavedAddressSpec(
    id: 'ADDR-2',
    tag: 'Office / Clinic',
    street: 'Shop No. 12, Ground Floor, Sai Plaza',
    area: 'Station Road, Opposite Platform 1',
    cityPincode: 'Virar West, Palghar · 401303',
    phone: '+91 98765 43210',
    isDefault: false,
  ),
  SavedAddressSpec(
    id: 'ADDR-3',
    tag: 'Parents',
    street: 'Bungalow 4, Shanti Nagar Society',
    area: 'Behind Reliance Petrol Pump',
    cityPincode: 'Nandurbar City · 425412',
    phone: '+91 91234 56789',
    isDefault: false,
  ),
];
