import 'package:flutter/material.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/category_services_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';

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
            onPageChanged: (idx) {
              SahyakFeel.select();
              setState(() => _activePage = idx);
            },
            children: [
              _buildPromoCard(
                headline: 'Leak-Free Piping – Same-Day Plumbing & Mixer Repairs.',
                ctaLabel: 'PLUMBING >',
                imageAsset: 'assets/images/plumbing_service.jpg',
                targetCategoryId: 'plumbing',
              ),
              _buildPromoCard(
                headline: 'Safe MCB & Rewiring – Verified Electricians at Door.',
                ctaLabel: 'ELECTRICIAN >',
                imageAsset: 'assets/images/electrician_service.jpg',
                targetCategoryId: 'electrician',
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
    return Pressable(
      scale: 0.975,
      child: GestureDetector(
        onTap: () {
          SahyakFeel.press();
          final category = kAllCategories.firstWhere((c) => c.id == targetCategoryId);
          Navigator.push(
            context,
            sahyakRoute(CategoryServicesScreen(category: category)),
          );
        },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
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
      ),
    );
  }
}
