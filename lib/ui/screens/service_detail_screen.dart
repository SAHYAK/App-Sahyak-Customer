import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/screens/slot_booking_sheet.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/included_excluded_card.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';
import 'package:sahyak_customer/ui/widgets/service_scope_card.dart';

/// Service Detail Screen with photographic hero and visual scope cards (Urban Company model).
/// Follows UI Anti-Chaos Protocol: 1 primary action, token lines, honest disclosure.
class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({super.key});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  int _unitsCount = 1;
  bool _includeValveKit = false;
  bool _includePressureTest = false;
  String _selectedScope = '1 Bathroom';

  int get _totalPrice {
    int total = _unitsCount * 449;
    if (_includeValveKit) total += 129;
    if (_includePressureTest) total += 99;
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Plumbing Leak & Mixer Service')),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroImageCard(),
                const SizedBox(height: 14),
                _buildTonnageSelector(),
                const SizedBox(height: 14),
                _buildRateCard(),
                const SizedBox(height: 14),
                const ServiceScopeCard(categoryId: 'plumbing'),
                const SizedBox(height: 14),
                const IncludedExcludedCard(showInspectionAdjustment: true, compact: true),
                const SizedBox(height: 14),
                _buildAddonsCard(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          _buildFloatingDock(context),
        ],
      ),
    );
  }

  Widget _buildHeroImageCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppImage(
            assetPath: 'assets/images/plumbing_service.jpg',
            width: double.infinity,
            height: 160,
            borderRadius: AppTheme.cardRadius,
            hasBorder: false,
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                      child: const Row(
                        children: [
                          Icon(Icons.star_rounded, color: AppTheme.verifiedGreenDark, size: 14),
                          SizedBox(width: 3),
                          Text('4.86 (14.2k)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.verifiedGreenDark)),
                        ],
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Concealed Leak & Mixer Service', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                const SizedBox(height: 4),
                const Text('Acoustic Pinpoint · Brass & CPVC · 45 mins', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTonnageSelector() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SahyakIcons.jobScope(size: 15),
              const SizedBox(width: 6),
              const Text('Job Scope', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textPrimary)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: ['1 Bathroom', 'Kitchen & Sink', 'Full Flat'].map((scope) {
              final isSelected = _selectedScope == scope;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(scope),
                  selected: isSelected,
                  selectedColor: AppTheme.primaryLight,
                  backgroundColor: AppTheme.surfaceMuted,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  labelStyle: TextStyle(
                    color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 12,
                  ),
                  onSelected: (_) {
                    SahyakFeel.tapSelect();
                    setState(() => _selectedScope = scope);
                  },
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRateCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Pipe Leak & Mixer Fix', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                const Text('PTFE thread seal · Joint pressure verify', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Text('₹449', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
                    const SizedBox(width: 6),
                    const Text('₹599', style: TextStyle(fontSize: 12, color: AppTheme.textMuted, decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                      child: const Text('25% OFF', style: TextStyle(color: AppTheme.verifiedGreenDark, fontSize: 9, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildStepper(
            count: _unitsCount,
            onDecrement: () {
              if (_unitsCount > 1) {
                SahyakFeel.serviceRemoved();
                setState(() => _unitsCount--);
              }
            },
            onIncrement: () {
              SahyakFeel.serviceAdded();
              setState(() => _unitsCount++);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStepper({required int count, required VoidCallback onDecrement, required VoidCallback onIncrement}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primaryLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.primary.withAlpha(90)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.remove, size: 16, color: AppTheme.primaryDark),
            onPressed: onDecrement,
          ),
          Text('$count', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.primaryDark)),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.add, size: 16, color: AppTheme.primaryDark),
            onPressed: onIncrement,
          ),
        ],
      ),
    );
  }

  Widget _buildAddonsCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Optional Addons', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 6),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            activeColor: AppTheme.primary,
            title: const Text('Valve & Washer Seal Kit (+₹129)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            subtitle: const Text('Brass nipple & silicone gasket pack', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
            value: _includeValveKit,
            onChanged: (val) {
              final next = val ?? false;
              next ? SahyakFeel.serviceAdded() : SahyakFeel.serviceRemoved();
              setState(() => _includeValveKit = next);
            },
          ),
          const Divider(height: 1, color: AppTheme.border),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            activeColor: AppTheme.primary,
            title: const Text('Drain Trap Unblock Flush (+₹99)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            subtitle: const Text('High-pressure de-clog', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
            value: _includePressureTest,
            onChanged: (val) {
              final next = val ?? false;
              next ? SahyakFeel.serviceAdded() : SahyakFeel.serviceRemoved();
              setState(() => _includePressureTest = next);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingDock(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          border: const Border(top: BorderSide(color: AppTheme.border)),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, -2)),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('₹$_totalPrice', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppTheme.textPrimary)),
                  Text('$_unitsCount item(s)', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                ],
              ),
              const Spacer(),
              Pressable(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(150, 46)),
                  onPressed: () {
                    SahyakFeel.press();
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => SlotBookingSheet(totalPrice: _totalPrice),
                    );
                  },
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Select Slot'),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_rounded, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
