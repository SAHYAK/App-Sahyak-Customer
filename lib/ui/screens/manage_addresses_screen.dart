import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Manage Saved Addresses Sub-Screen backed by CustomerSessionNotifier + SQLite.
/// Strictly follows UI Anti-Chaos Protocol: 1 primary action, zero subtext virus.
class ManageAddressesScreen extends StatefulWidget {
  final bool selectMode;

  const ManageAddressesScreen({
    super.key,
    this.selectMode = false,
  });

  @override
  State<ManageAddressesScreen> createState() => _ManageAddressesScreenState();
}

class _ManageAddressesScreenState extends State<ManageAddressesScreen> {
  int _selectedAddressIndex = 0;
  List<SavedAddressSpec> _fallbackAddresses = List.of(kDefaultSavedAddresses);

  ProviderContainer? _tryContainer(BuildContext context) {
    try {
      return ProviderScope.containerOf(context, listen: false);
    } catch (_) {
      return null;
    }
  }

  List<SavedAddressSpec> _currentAddresses(BuildContext context) {
    final container = _tryContainer(context);
    if (container == null) return _fallbackAddresses;
    return container.read(customerSessionProvider).savedAddresses;
  }

  @override
  Widget build(BuildContext context) {
    final addresses = _currentAddresses(context);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(widget.selectMode ? 'Select Service Address' : 'Saved Addresses'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        itemCount: addresses.length,
        itemBuilder: (context, index) {
          final item = addresses[index];
          final isSelected = _selectedAddressIndex == index;
          return _buildAddressCard(item, index, isSelected);
        },
      ),
      bottomNavigationBar: _buildBottomDock(),
    );
  }

  Widget _buildAddressCard(SavedAddressSpec item, int index, bool isSelected) {
    return Pressable(
      scale: 0.985,
      child: GestureDetector(
        onTap: () {
          SahyakFeel.locationLocked();
          setState(() => _selectedAddressIndex = index);
          _tryContainer(context)?.read(customerSessionProvider.notifier).selectSavedAddress(item);
          if (widget.selectMode) {
            Navigator.pop(context, item.fullLine);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: AppMotion.fastMs),
          curve: AppMotion.easeOut,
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
                  _addressTypeBadge(item.tag),
                  const SizedBox(width: 8),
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
                      child: Text(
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
              Text(item.street, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
              const SizedBox(height: 2),
              Text(item.area, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
              const SizedBox(height: 2),
              Text(item.cityPincode, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textMuted)),
              const SizedBox(height: 6),
              Text('Contact: ${item.phone}', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
            ],
          ),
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
        child: Pressable(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.buttonRadius)),
            ),
            icon: SahyakIcons.addAddressPin(size: 20),
            label: const Text('Add New Address', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            onPressed: () {
              SahyakFeel.press();
              _showAddAddressSheet();
            },
          ),
        ),
      ),
    );
  }

  Widget _addressTypeBadge(String tag) {
    final normalized = tag.toLowerCase();
    final isResidential = normalized == 'home' || normalized == 'parents';
    final Widget icon = normalized == 'home'
        ? SahyakIcons.sahyakTab(active: true, size: 22)
        : (normalized == 'parents'
            ? SahyakIcons.parentsBungalow(size: 22)
            : SahyakIcons.officeClinic(size: 22));
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: isResidential ? AppTheme.primarySoft : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isResidential ? AppTheme.primaryBorder : const Color(0xFFCBD5E1),
        ),
      ),
      child: Center(child: icon),
    );
  }

  void _showAddAddressSheet() {
    final flatCtrl = TextEditingController();
    final streetCtrl = TextEditingController();
    final landmarkCtrl = TextEditingController();
    final pincodeCtrl = TextEditingController();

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
              _buildInputField('House / Flat / Shop Number', 'e.g. Flat B-201', flatCtrl),
              const SizedBox(height: 10),
              _buildInputField('Building Name & Street Area', 'e.g. Royal Heights, Bolinj Road', streetCtrl),
              const SizedBox(height: 10),
              _buildInputField('Landmark', 'e.g. Opposite Post Office', landmarkCtrl),
              const SizedBox(height: 10),
              _buildInputField('Pincode', '401303', pincodeCtrl, keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.buttonRadius)),
                ),
                onPressed: () {
                  final container = _tryContainer(context);
                  if (container != null) {
                    container.read(customerSessionProvider.notifier).addSavedAddress(
                          street: flatCtrl.text.trim(),
                          area: streetCtrl.text.trim(),
                          landmark: landmarkCtrl.text.trim(),
                          pincode: pincodeCtrl.text.trim(),
                        );
                  } else {
                    setState(() {
                      _fallbackAddresses = [
                        SavedAddressSpec(
                          id: 'ADDR-NEW',
                          tag: 'Other',
                          street: flatCtrl.text.trim().isEmpty ? 'Flat B-201' : flatCtrl.text.trim(),
                          area: streetCtrl.text.trim(),
                          cityPincode: 'Pin · ${pincodeCtrl.text.trim().isEmpty ? '401303' : pincodeCtrl.text.trim()}',
                          phone: '+91 98765 43210',
                        ),
                        ..._fallbackAddresses,
                      ];
                    });
                  }
                  SahyakFeel.serviceAdded();
                  setState(() {});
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

  Widget _buildInputField(
    String label,
    String hint,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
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
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: AppTheme.primary, width: 1.5)),
          ),
        ),
      ],
    );
  }
}
