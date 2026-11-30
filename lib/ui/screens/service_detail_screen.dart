import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/slot_booking_sheet.dart';

/// Service Detail & Transparent Rate Card Screen based on Urban Company & Thumbtack.
/// Pure 100% Crisp Light Mode with floating cart dock and explicit included/excluded checklists.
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
      appBar: AppBar(
        title: const Text('Split AC Jet Cleaning'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroHeader(),
                const SizedBox(height: 16),
                _buildThumbtackScopeSelector(),
                const SizedBox(height: 16),
                _buildItemizedRateCard(),
                const SizedBox(height: 16),
                _buildAddonsSection(),
                const SizedBox(height: 16),
                _buildInclusionsExclusionsChecklist(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          _buildFloatingCartDock(context),
        ],
      ),
    );
  }

  Widget _buildHeroHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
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
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.star_rounded, color: AppTheme.verifiedGreenDark, size: 16),
                    SizedBox(width: 4),
                    Text('4.86 (14.2k reviews)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.verifiedGreenDark)),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryLight,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('30-Day Warranty', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 11, color: AppTheme.primaryDark)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Split AC Deep Jet Cleaning (Indoor + Outdoor)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 4),
          const Text('High-pressure 200 PSI power jet eliminates deep-seated dirt, fungus & bad odors. Restores 100% cooling efficiency.', style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildThumbtackScopeSelector() {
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
          const Text('Select AC Tonnage', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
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
                  labelStyle: TextStyle(
                    color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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

  Widget _buildItemizedRateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Primary Service Package', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Power Jet Wash (Indoor + Outdoor)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
                    const SizedBox(height: 2),
                    const Text('Includes coil jacket cover & floor protection mat', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Text('₹499', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
                        const SizedBox(width: 8),
                        const Text('₹699', style: TextStyle(fontSize: 13, color: AppTheme.textMuted, decoration: TextDecoration.lineThrough)),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                          child: const Text('28% OFF', style: TextStyle(color: AppTheme.verifiedGreenDark, fontSize: 10, fontWeight: FontWeight.bold)),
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
        ],
      ),
    );
  }

  Widget _buildStepper({required int count, required VoidCallback onDecrement, required VoidCallback onIncrement}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primaryLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.primary.withAlpha(100)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.remove, size: 16, color: AppTheme.primaryDark),
            onPressed: onDecrement,
          ),
          Text('$count', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.primaryDark)),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.add, size: 16, color: AppTheme.primaryDark),
            onPressed: onIncrement,
          ),
        ],
      ),
    );
  }

  Widget _buildAddonsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Recommended Addons', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            activeColor: AppTheme.primary,
            title: const Text('Anti-Bacterial Foam Flush', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            subtitle: const Text('Kills 99.9% germs, restores fresh scent (+₹149)', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
            value: _includeFoamSpray,
            onChanged: (val) => setState(() => _includeFoamSpray = val ?? false),
          ),
          const Divider(height: 1, color: AppTheme.border),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            activeColor: AppTheme.primary,
            title: const Text('Drain Pipe High-Pressure De-clog', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            subtitle: const Text('Prevents indoor AC water leakage (+₹99)', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
            value: _includeDrainFlush,
            onChanged: (val) => setState(() => _includeDrainFlush = val ?? false),
          ),
        ],
      ),
    );
  }

  Widget _buildInclusionsExclusionsChecklist() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('What is Included vs Not Included', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _buildCheckItem(true, 'Full 200 PSI jet wash of cooling coils & blower wheel'),
          _buildCheckItem(true, 'Outdoor condenser unit power wash (with waterproof jacket)'),
          _buildCheckItem(true, 'Post-service cleanup with zero wall or floor staining'),
          const SizedBox(height: 6),
          const Divider(height: 1, color: AppTheme.border),
          const SizedBox(height: 6),
          _buildCheckItem(false, 'Freon gas refill (available as separate item: ₹1,850)'),
          _buildCheckItem(false, 'Compressor or PCB replacement (diagnosed separately)'),
        ],
      ),
    );
  }

  Widget _buildCheckItem(bool isIncluded, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isIncluded ? Icons.check_circle_rounded : Icons.cancel_rounded,
            size: 16,
            color: isIncluded ? AppTheme.verifiedGreen : AppTheme.textMuted,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: isIncluded ? AppTheme.textPrimary : AppTheme.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingCartDock(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          border: const Border(top: BorderSide(color: AppTheme.border, width: 1)),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 10, offset: const Offset(0, -2)),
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
                  Text('₹$_totalPrice', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: AppTheme.textPrimary)),
                  Text(
                    '$_acUnitsCount unit(s) · View Breakup',
                    style: const TextStyle(fontSize: 11, color: AppTheme.primaryDark, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(160, 48),
                ),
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
                    SizedBox(width: 6),
                    Icon(Icons.arrow_forward_rounded, size: 18),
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
