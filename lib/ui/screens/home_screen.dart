import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/cart_summary_screen.dart';
import 'package:sahyak_customer/ui/screens/category_services_screen.dart';
import 'package:sahyak_customer/ui/screens/city_selector_sheet.dart';
import 'package:sahyak_customer/ui/screens/search_services_screen.dart';
import 'package:sahyak_customer/ui/screens/sub_category_pricing_screen.dart';
import 'package:sahyak_customer/ui/screens/wallet_coin_screen.dart';
import 'package:sahyak_customer/ui/widgets/category_grid_tile.dart';
import 'package:sahyak_customer/ui/widgets/home_promo_carousel.dart';
import 'package:sahyak_customer/ui/widgets/pro_trade_desks_strip.dart';
import 'package:sahyak_customer/ui/widgets/service_showcase_cards.dart';

/// Discovery Home Feed focused on the 4 prime home trades:
/// Elevated Location/Wallet/Cart/Search Header + 2x2 Prime Trade Bento Grid +
/// Prime Promo Carousel + "Most used services" row + 4 Core Trade Showcases.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          _buildTintedTopHeader(context, ref, session),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Prime Home Services',
                        style: AppTheme.display(size: 16.5, weight: FontWeight.w800),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppTheme.verifiedGreenBg,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.verifiedGreen.withAlpha(70)),
                      ),
                      child: const Text(
                        '4 Core Trades',
                        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppTheme.verifiedGreenDark),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildCategoryGrid(context),
                const SizedBox(height: 16),
                const HomePromoCarousel(),
                const SizedBox(height: 18),
                const Text(
                  'Most used services',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                ),
                const SizedBox(height: 12),
                _buildMostUsedCarousel(context, ref, session),
                const SizedBox(height: 18),
                const ProTradeDesksStrip(),
                const SizedBox(height: 20),
                ...kAllCategories.map((cat) => _buildCategoryShowcaseSection(context, cat)),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTintedTopHeader(BuildContext context, WidgetRef ref, CustomerSessionState session) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(bottom: BorderSide(color: AppTheme.border)),
        boxShadow: [
          BoxShadow(color: Color(0x060F172A), blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => CitySelectorSheet.show(
                      context,
                      currentCity: session.locationLabel,
                      onCitySelected: (city, pincode) {
                        ref.read(customerSessionProvider.notifier).updateLocation(
                              'HOME',
                              '$city - $pincode',
                              '$city, India · $pincode',
                            );
                      },
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 22, color: AppTheme.textPrimary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      session.addressTag,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: AppTheme.primary),
                                    ),
                                  ),
                                  const Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: AppTheme.primary),
                                ],
                              ),
                              Text(
                                session.locationLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 11.5, color: AppTheme.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.account_balance_wallet_outlined, color: AppTheme.textPrimary, size: 24),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WalletCoinScreen())),
                    ),
                    Positioned(
                      right: 6,
                      bottom: 8,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                        child: const Icon(Icons.add, size: 10, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined, color: AppTheme.textPrimary, size: 24),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartSummaryScreen())),
                    ),
                    if (session.cartItemCount > 0)
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(color: AppTheme.errorRed, shape: BoxShape.circle),
                          child: Text(
                            '${session.cartItemCount}',
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchServicesScreen())),
              child: Container(
                height: 46,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppTheme.surface.withAlpha(235),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search_rounded, color: AppTheme.textMuted, size: 20),
                    SizedBox(width: 10),
                    Text('Search for services', style: TextStyle(fontSize: 14, color: AppTheme.textMuted)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.24,
      ),
      itemCount: kAllCategories.length,
      itemBuilder: (context, index) {
        final cat = kAllCategories[index];
        return CategoryGridTile(
          title: cat.title,
          tagline: cat.tagline,
          imageAsset: cat.bannerAsset,
          iconKey: cat.iconKey,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CategoryServicesScreen(category: cat)),
          ),
        );
      },
    );
  }

  Widget _buildMostUsedCarousel(BuildContext context, WidgetRef ref, CustomerSessionState session) {
    final notifier = ref.read(customerSessionProvider.notifier);
    final items = kAllServices.take(5).toList();

    return SizedBox(
      height: 215,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, idx) {
          final srv = items[idx];
          final cat = kAllCategories.firstWhere((c) => c.id == srv.categoryId, orElse: () => kAllCategories.first);
          return MostUsedServiceCard(
            service: srv,
            quantity: session.quantityOf(srv.id),
            onAdd: () => notifier.addService(srv),
            onDecrement: () => notifier.decrementService(srv.id),
            onCardTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SubCategoryPricingScreen(category: cat, subCategory: cat.subCategories.first),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryShowcaseSection(BuildContext context, ServiceCategorySpec cat) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  cat.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryServicesScreen(category: cat))),
                child: const Text('View all', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primaryDark)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 170,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: cat.subCategories.length.clamp(0, 5),
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final sub = cat.subCategories[idx];
                return ServicePortraitCard(
                  label: sub.title,
                  imageAsset: sub.imageAsset,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SubCategoryPricingScreen(category: cat, subCategory: sub),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
