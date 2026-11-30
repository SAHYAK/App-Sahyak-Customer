import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Manage Saved Addresses Sub-Screen.
/// Strictly follows UI Anti-Chaos Protocol:
/// 1 primary action, zero subtext virus, 100% crisp light mode.
class ManageAddressesScreen extends StatefulWidget {
  final bool selectMode;

  const ManageAddressesScreen({
    super.key,
    this.selectMode = false,
  });

  @override
  State<ManageAddressesScreen> createState() => _ManageAddressesScreenState();
}

class _AddressItem {
  final String id;
  final String tag;
  final String addressLine1;
  final String addressLine2;
  final String cityPincode;
  final String phone;
  final bool isDefault;

  const _AddressItem({
    required this.id,
    required this.tag,
    required this.addressLine1,
    required this.addressLine2,
    required this.cityPincode,
    required this.phone,
    this.isDefault = false,
  });
}

class _ManageAddressesScreenState extends State<ManageAddressesScreen> {
  int _selectedAddressIndex = 0;

  final List<_AddressItem> _addresses = [
    const _AddressItem(
      id: 'ADDR-1',
      tag: 'Home',
      addressLine1: 'Flat A-402, Gokul Horizon CHS',
      addressLine2: 'Near D-Mart, Bolinj Road',
      cityPincode: 'Virar West, Palghar · 401303',
      phone: '+91 98765 43210',
      isDefault: true,
    ),
    const _AddressItem(
      id: 'ADDR-2',
      tag: 'Office / Clinic',
      addressLine1: 'Shop No. 12, Ground Floor, Sai Plaza',
      addressLine2: 'Station Road, Opposite Platform 1',
      cityPincode: 'Virar West, Palghar · 401303',
      phone: '+91 98765 43210',
      isDefault: false,
    ),
    const _AddressItem(
      id: 'ADDR-3',
      tag: 'Parents',
      addressLine1: 'Bunglow 4, Shanti Nagar Society',
      addressLine2: 'Behind Reliance Petrol Pump',
      cityPincode: 'Nandurbar City · 425412',
      phone: '+91 91234 56789',
      isDefault: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(widget.selectMode ? 'Select Service Address' : 'Saved Addresses'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        itemCount: _addresses.length,
        itemBuilder: (context, index) {
          final item = _addresses[index];
          final isSelected = _selectedAddressIndex == index;
          return _buildAddressCard(item, index, isSelected);
        },
      ),
      bottomNavigationBar: _buildBottomDock(),
    );
  }

  Widget _buildAddressCard(_AddressItem item, int index, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() => _selectedAddressIndex = index);
        if (widget.selectMode) {
          Navigator.pop(context, item.addressLine1);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppTheme.primary.withAlpha(20),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  item.tag == 'Home' ? Icons.home_rounded : Icons.apartment_rounded,
                  size: 16,
                  color: AppTheme.primaryDark,
                ),
                const SizedBox(width: 6),
                Text(
                  item.tag,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary),
                ),
                const SizedBox(width: 8),
                if (item.isDefault)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'DEFAULT',
                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.primaryDark),
                    ),
                  ),
                const Spacer(),
                Icon(
                  isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
                  color: isSelected ? AppTheme.primary : AppTheme.textMuted,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(item.addressLine1, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
            const SizedBox(height: 2),
            Text(item.addressLine2, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
            const SizedBox(height: 2),
            Text(item.cityPincode, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textMuted)),
            const SizedBox(height: 6),
            Text('Contact: ${item.phone}', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomDock() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.border, width: 1)),
      ),
      child: SafeArea(
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.buttonRadius)),
          ),
          icon: const Icon(Icons.add_location_alt_rounded, size: 18),
          label: const Text('Add New Address', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          onPressed: _showAddAddressSheet,
        ),
      ),
    );
  }

  void _showAddAddressSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Add New Address', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildInputField('House / Flat / Shop Number', 'e.g. Flat B-201'),
              const SizedBox(height: 10),
              _buildInputField('Building Name & Street Area', 'e.g. Royal Heights, Bolinj Road'),
              const SizedBox(height: 10),
              _buildInputField('Landmark', 'e.g. Opposite Post Office'),
              const SizedBox(height: 10),
              _buildInputField('Pincode', '401303', keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.buttonRadius)),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Address saved successfully!')),
                  );
                },
                child: const Text('Save Address'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInputField(String label, String hint, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
        const SizedBox(height: 4),
        TextField(
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 13, color: AppTheme.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            filled: true,
            fillColor: AppTheme.background,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppTheme.border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppTheme.border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppTheme.primary, width: 1.5)),
          ),
        ),
      ],
    );
  }
}
