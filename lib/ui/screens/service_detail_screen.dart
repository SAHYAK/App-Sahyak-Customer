import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/slot_booking_sheet.dart';

/// Service Detail & Transparent Rate Card Screen.
/// Follows UI Anti-Chaos Protocol: token lines, 1-primary button, clean disclosure.
class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({super.key});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  int _acUnitsCount = 1;
  bool _includeFoamSpray = false;
  bool _includeDrainFlush = false;
  String _selectedTonnage = '1.5 Ton';

  int get _totalPrice {
    int total = _acUnitsCount * 499;
    if (_includeFoamSpray) total += 149;
    if (_includeDrainFlush) total += 99;
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Split AC Jet Cleaning')),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroCard(),
                const SizedBox(height: 14),
                _buildTonnageSelector(),
                const SizedBox(height: 14),
                _buildRateCard(),
                const SizedBox(height: 14),
                _buildAddonsCard(),
                const SizedBox(height: 14),
                _buildInclusionsChecklist(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          _buildFloatingDock(context),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(4)),
                child: const Text('30-Day Warranty', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: AppTheme.primaryDark)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Split AC Deep Jet Cleaning', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 4),
          const Text('200 PSI Pressure · Indoor & Outdoor · 45 mins', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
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
          const Text('AC Tonnage', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          Row(
            children: ['1 Ton', '1.5 Ton', '2 Ton+'].map((ton) {
              final isSelected = _selectedTonnage == ton;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(ton),
                  selected: isSelected,
                  selectedColor: AppTheme.primaryLight,
                  backgroundColor: AppTheme.surfaceMuted,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  labelStyle: TextStyle(
                    color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 12,
                  ),
                  onSelected: (_) => setState(() => _selectedTonnage = ton),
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
                const Text('Power Jet Wash', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                const Text('Coil jacket · Floor mat protection', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Text('₹499', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
                    const SizedBox(width: 6),
                    const Text('₹699', style: TextStyle(fontSize: 12, color: AppTheme.textMuted, decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                      child: const Text('28% OFF', style: TextStyle(color: AppTheme.verifiedGreenDark, fontSize: 9, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildStepper(
            count: _acUnitsCount,
            onDecrement: () {
              if (_acUnitsCount > 1) setState(() => _acUnitsCount--);
            },
            onIncrement: () => setState(() => _acUnitsCount++),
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
            icon: const Icon(Icons.remove, size: 16, color: AppTheme.primaryDark),
            onPressed: onDecrement,
          ),
          Text('$count', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.primaryDark)),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.add, size: 16, color: AppTheme.primaryDark),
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
            title: const Text('Foam Flush (+₹149)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            subtitle: const Text('Anti-bacterial disinfectant', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
            value: _includeFoamSpray,
            onChanged: (val) => setState(() => _includeFoamSpray = val ?? false),
          ),
          const Divider(height: 1, color: AppTheme.border),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            activeColor: AppTheme.primary,
            title: const Text('Drain Pipe Flush (+₹99)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            subtitle: const Text('High-pressure de-clog', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
            value: _includeDrainFlush,
            onChanged: (val) => setState(() => _includeDrainFlush = val ?? false),
          ),
        ],
      ),
    );
  }

  Widget _buildInclusionsChecklist() {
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
          const Text('Scope of Work', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          _buildCheckItem(true, '200 PSI jet wash of coils and blower wheel'),
          _buildCheckItem(true, 'Outdoor condenser unit wash with jacket'),
          _buildCheckItem(true, 'Post-service cleanup with zero floor stains'),
          const SizedBox(height: 4),
          const Divider(height: 1, color: AppTheme.border),
          const SizedBox(height: 4),
          _buildCheckItem(false, 'Freon gas refill (Rate card: ₹1,850)'),
          _buildCheckItem(false, 'Compressor / PCB repairs'),
        ],
      ),
    );
  }

  Widget _buildCheckItem(bool isIncluded, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            isIncluded ? Icons.check_circle_rounded : Icons.cancel_rounded,
            size: 15,
            color: isIncluded ? AppTheme.verifiedGreen : AppTheme.textMuted,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: isIncluded ? AppTheme.textPrimary : AppTheme.textMuted,
              ),
            ),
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
                  Text('$_acUnitsCount item(s)', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(150, 46)),
                onPressed: () {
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
            ],
          ),
        ),
      ),
    );
  }
}
