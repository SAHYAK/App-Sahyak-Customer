import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/checkout_confirm_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Cart Summary & 2x2 Date Selector Screen cloned from Chayan-Karo `store_screen_04.png`.
/// Features `Selected Services`, `Frequently added together` strip, and `Select date` 2x2 grid.
class CartSummaryScreen extends ConsumerStatefulWidget {
  const CartSummaryScreen({super.key});

  @override
  ConsumerState<CartSummaryScreen> createState() => _CartSummaryScreenState();
}

class _CartSummaryScreenState extends ConsumerState<CartSummaryScreen> {
  int _selectedDateIdx = 0;

  late final List<Map<String, String>> _dateOptions = _buildDynamicDates();

  static List<Map<String, String>> _buildDynamicDates() {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final now = DateTime.now();
    return List.generate(4, (i) {
      final d = now.add(Duration(days: i));
      final dayLabel = i == 0 ? 'Today' : (i == 1 ? 'Tomorrow' : weekdays[d.weekday - 1]);
      final dayNum = d.day.toString().padLeft(2, '0');
      final mon = months[d.month - 1];
      return {'day': dayLabel, 'num': dayNum, 'full': '$dayLabel, $dayNum $mon'};
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        centerTitle: true,
        title: Text('Summary', style: AppTheme.display(size: 18, weight: FontWeight.w800)),
      ),
      body: session.cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SahyakIcons.serviceBag(size: 64),
                  const SizedBox(height: 12),
                  const Text('Your Cart is Empty', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(minimumSize: const Size(180, 44)),
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Explore Services'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                    children: [
                      _buildSelectedServicesCard(session),
                      const SizedBox(height: 18),
                      Text(
                        'Frequently added together',
                        style: AppTheme.display(size: 16, weight: FontWeight.w800),
                      ),
                      const SizedBox(height: 10),
                      _buildFrequentlyAddedRow(session),
                    ],
                  ),
                ),
                _buildSelectDateBottomSheet(context, session),
              ],
            ),
    );
  }

  Widget _buildSelectedServicesCard(CustomerSessionState session) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selected Services (${session.cartItemCount} items)',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),
          ...session.cartItems.map((line) => _buildCartLineRow(line)),
        ],
      ),
    );
  }

  Widget _buildCartLineRow(CartLineItem line) {
    final notifier = ref.read(customerSessionProvider.notifier);
    final compactBullet = line.service.bullets.isNotEmpty
        ? line.service.bullets.first
        : '${line.service.durationLabel} · Verified Visit';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: AppTheme.cardDecoration(radius: 12, elevated: false),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImage(assetPath: line.service.imageAsset, width: 62, height: 62, borderRadius: 10),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        line.service.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.display(size: 14, weight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '₹${line.lineTotal}',
                      style: AppTheme.mono(size: 14, weight: FontWeight.w700, color: AppTheme.primaryDark),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '★ ${line.service.rating} · ${line.service.durationLabel}',
                  style: AppTheme.mono(size: 11, weight: FontWeight.w600, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  '• $compactBullet',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.body(size: 11.5, color: AppTheme.textMuted),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _qtyBtn(Icons.remove, () {
                      SahyakFeel.serviceRemoved();
                      notifier.decrementService(line.service.id);
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 140),
                        child: Text(
                          '${line.quantity}',
                          key: ValueKey<int>(line.quantity),
                          style: AppTheme.mono(size: 13, weight: FontWeight.w700),
                        ),
                      ),
                    ),
                    _qtyBtn(Icons.add, () {
                      SahyakFeel.serviceAdded();
                      notifier.addService(line.service);
                    }),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppTheme.primary),
        ),
        child: Icon(icon, size: 14, color: AppTheme.primaryDark),
      ),
    );
  }

  Widget _buildFrequentlyAddedRow(CustomerSessionState session) {
    final addons = kAllServices.where((s) => s.isAddon || s.price < 500).take(4).toList();
    final notifier = ref.read(customerSessionProvider.notifier);

    return SizedBox(
      height: 154,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: addons.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, idx) {
          final item = addons[idx];
          return Pressable(
            scale: 0.95,
            child: GestureDetector(
              onTap: () {
                SahyakFeel.serviceAdded();
                notifier.addService(item);
              },
              child: Container(
                width: 116,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: AppImage(assetPath: item.imageAsset, width: 98, height: 74, borderRadius: 8),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                    ),
                    Text(
                      '+ Add ₹${item.price}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppTheme.primaryDark),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSelectDateBottomSheet(BuildContext context, CustomerSessionState session) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [BoxShadow(color: Color(0x16000000), blurRadius: 12, offset: Offset(0, -3))],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select date',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.15,
              ),
              itemCount: _dateOptions.length,
              itemBuilder: (context, idx) {
                final opt = _dateOptions[idx];
                final isSelected = _selectedDateIdx == idx;
                return Pressable(
                  scale: 0.96,
                  child: GestureDetector(
                    onTap: () {
                      SahyakFeel.tapSelect();
                      setState(() => _selectedDateIdx = idx);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: AppMotion.fastMs),
                      curve: AppMotion.easeOut,
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primaryLight.withAlpha(110) : AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? AppTheme.primary : AppTheme.border,
                          width: isSelected ? 1.8 : 1.0,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(opt['day']!, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                          const SizedBox(height: 2),
                          Text(
                            opt['num']!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            Pressable(
              child: ElevatedButton(
                onPressed: () {
                  SahyakFeel.press();
                  Navigator.push(
                    context,
                    sahyakRoute(
                      CheckoutConfirmScreen(
                        scheduledDateLabel: _dateOptions[_selectedDateIdx]['full']!,
                      ),
                    ),
                  );
                },
                child: Text('Proceed · ₹${session.cartTotalAmount}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
