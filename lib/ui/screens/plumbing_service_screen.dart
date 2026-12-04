import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/screens/slot_booking_sheet.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/included_excluded_card.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Plumbing & Pressure Pumps Rate Card Sub-Screen.
/// Follows UI Anti-Chaos Protocol: token lines, 1 primary action, zero subtext virus.
class PlumbingServiceScreen extends StatefulWidget {
  const PlumbingServiceScreen({super.key});

  @override
  State<PlumbingServiceScreen> createState() => _PlumbingServiceScreenState();
}

class _PlumbingServiceScreenState extends State<PlumbingServiceScreen> {
  final Map<String, int> _cart = {
    'Pressure Pump Service': 0,
    'Concealed Leakage Fix': 0,
    'Tap Cartridge Swap': 0,
    'Overhead Tank Cleaning': 0,
  };

  final Map<String, int> _prices = {
    'Pressure Pump Service': 599,
    'Concealed Leakage Fix': 449,
    'Tap Cartridge Swap': 199,
    'Overhead Tank Cleaning': 899,
  };

  int get _totalCartPrice {
    int total = 0;
    _cart.forEach((key, count) {
      total += count * (_prices[key] ?? 0);
    });
    return total;
  }

  int get _totalItems => _cart.values.fold(0, (sum, count) => sum + count);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Plumbing & Pumps')),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBanner(),
                const SizedBox(height: 14),
                _buildRateCardItem(
                  'Pressure Pump Service',
                  'Impeller check · Pressure switch calibration',
                  599,
                  799,
                ),
                const SizedBox(height: 10),
                _buildRateCardItem(
                  'Concealed Leakage Fix',
                  'Acoustic pipe leak detector · Wall seal',
                  449,
                  599,
                ),
                const SizedBox(height: 10),
                _buildRateCardItem(
                  'Tap Cartridge Swap',
                  'Brass spindle replacement · Drip elimination',
                  199,
                  299,
                ),
                const SizedBox(height: 10),
                _buildRateCardItem(
                  'Overhead Tank Cleaning',
                  'High-pressure jet wash · UV disinfection',
                  899,
                  1199,
                ),
                const SizedBox(height: 14),
                const IncludedExcludedCard(compact: true),
                const SizedBox(height: 14),
                _buildTrustStrip(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          if (_totalItems > 0) _buildFloatingDock(context),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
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
            height: 140,
            borderRadius: AppTheme.cardRadius,
            hasBorder: false,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                  child: const Text('Master Plumbers', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.verifiedGreenDark)),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SahyakIcons.gstInvoice(size: 14),
                    const SizedBox(width: 4),
                    Text('GST Invoice', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.primaryDark)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRateCardItem(String title, String tokenLine, int price, int originalPrice) {
    final count = _cart[title] ?? 0;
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
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                Text(tokenLine, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text('₹$price', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppTheme.textPrimary)),
                    const SizedBox(width: 6),
                    Text('₹$originalPrice', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted, decoration: TextDecoration.lineThrough)),
                  ],
                ),
              ],
            ),
          ),
          if (count == 0)
            Pressable(
              scale: 0.94,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(70, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                onPressed: () {
                  SahyakFeel.serviceAdded();
                  setState(() => _cart[title] = 1);
                },
                child: const Text('Add', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            )
          else
            Container(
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
                    icon: Icon(Icons.remove, size: 14, color: AppTheme.primaryDark),
                    onPressed: () {
                      SahyakFeel.serviceRemoved();
                      setState(() => _cart[title] = count - 1);
                    },
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: AppMotion.fastMs),
                    child: Text(
                      '$count',
                      key: ValueKey<int>(count),
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.primaryDark),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    icon: Icon(Icons.add, size: 14, color: AppTheme.primaryDark),
                    onPressed: () {
                      SahyakFeel.serviceAdded();
                      setState(() => _cart[title] = count + 1);
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTrustStrip() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 6,
        alignment: WrapAlignment.spaceAround,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SahyakIcons.plumbing(size: 16),
              const SizedBox(width: 4),
              const Text('Zero Wall Damage', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
            ],
          ),
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock_outline_rounded, size: 14, color: AppTheme.verifiedGreenDark),
              SizedBox(width: 4),
              Text('4-Digit Start OTP', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
            ],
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
                  Text('₹$_totalCartPrice', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppTheme.textPrimary)),
                  Text('$_totalItems item(s)', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                ],
              ),
              const Spacer(),
              Pressable(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(150, 46)),
                  onPressed: () {
                    SahyakFeel.press();
                    final summary = _cart.entries
                        .where((e) => e.value > 0)
                        .map((e) => '${e.value}x ${e.key}')
                        .join(', ');
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => SlotBookingSheet(
                        totalPrice: _totalCartPrice,
                        serviceSummary: summary.isEmpty ? 'Plumbing & Pump Service' : summary,
                        proName: 'Amit Kadam · Senior Plumber',
                        itemCount: _totalItems,
                      ),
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
