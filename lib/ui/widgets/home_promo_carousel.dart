import 'package:flutter/material.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/category_services_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Promo banner carousel matching Chayan-Karo `Light_01_home_feed_categories.png`.
/// Bold accent container + crisp headline + pill CTA + right white-bordered photo + dot indicator.
class HomePromoCarousel extends StatefulWidget {
  const HomePromoCarousel({super.key});

  @override
  State<HomePromoCarousel> createState() => _HomePromoCarouselState();
}

class _HomePromoCarouselState extends State<HomePromoCarousel> {
  final PageController _controller = PageController();
  int _activePage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 152,
          child: PageView(
            controller: _controller,
            onPageChanged: (idx) => setState(() => _activePage = idx),
            children: [
              _buildPromoCard(
                headline: 'Soft Feet, Fresh Feel – Professional Pedicure at Home .',
                ctaLabel: 'PEDICURE >',
                imageAsset: 'assets/images/pedicure_promo_banner.jpg',
                targetCategoryId: 'female_salon',
              ),
              _buildPromoCard(
                headline: 'PM Surya Ghar Solar – Up to ₹78,000 Govt Subsidy.',
                ctaLabel: 'SOLAR EPC >',
                imageAsset: 'assets/images/solar_rooftop_hero.png',
                targetCategoryId: 'solar_epc',
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(2, (idx) {
            final active = _activePage == idx;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 22 : 7,
              height: 6,
              decoration: BoxDecoration(
                color: active ? AppTheme.primary : AppTheme.primaryLight,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildPromoCard({
    required String headline,
    required String ctaLabel,
    required String imageAsset,
    required String targetCategoryId,
  }) {
    return GestureDetector(
      onTap: () {
        final category = kAllCategories.firstWhere((c) => c.id == targetCategoryId);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CategoryServicesScreen(category: category)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.primary, AppTheme.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    headline,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(64),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      ctaLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: AppImage(
                assetPath: imageAsset,
                width: 102,
                height: 112,
                borderRadius: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
