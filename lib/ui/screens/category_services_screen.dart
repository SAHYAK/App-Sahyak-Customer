import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/cart_summary_screen.dart';
import 'package:sahyak_customer/ui/screens/search_services_screen.dart';
import 'package:sahyak_customer/ui/screens/sub_category_pricing_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/included_excluded_card.dart';
import 'package:sahyak_customer/ui/widgets/persistent_cart_dock.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';
import 'package:sahyak_customer/ui/widgets/trade_desk_shortcut.dart';

/// Category Service Detail Screen displaying the 4 Core Trades, sub-categories, and rate card.
class CategoryServicesScreen extends ConsumerWidget {
  final ServiceCategorySpec category;

  const CategoryServicesScreen({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(customerSessionProvider).cartItemCount;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        title: Text(category.title, style: AppTheme.display(size: 17.5, weight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchServicesScreen()),
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: SahyakIcons.serviceBag(size: 24),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartSummaryScreen()),
                ),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppTheme.errorRed,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$cartCount',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBannerCard(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    category.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFA7F3D0)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SahyakIcons.shSafe(size: 16),
                      const SizedBox(width: 5),
                      const Text('SH safe', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: Color(0xFF065F46))),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.workspace_premium_outlined, size: 17, color: AppTheme.textMuted),
                const SizedBox(width: 6),
                Text('${category.rating}', style: const TextStyle(fontSize: 14, color: AppTheme.textPrimary)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.verified_outlined, size: 17, color: AppTheme.textMuted),
                const SizedBox(width: 6),
                Text(
                  '${category.categoryCount} service categories available',
                  style: const TextStyle(fontSize: 13.5, color: AppTheme.textPrimary),
                ),
              ],
            ),
            if (category.hasRateCard) ...[
              const SizedBox(height: 14),
              _buildViewRateCardTile(context),
            ],
            const SizedBox(height: 10),
            TradeDeskShortcut(categoryId: category.id),
            const SizedBox(height: 20),
            const Text(
              'Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 10,
                childAspectRatio: 0.78,
              ),
              itemCount: category.subCategories.length,
              itemBuilder: (context, index) {
                final sub = category.subCategories[index];
                return _buildSubCategoryTile(context, sub)
                    .animate()
                    .fadeIn(duration: 210.ms, delay: (25 * index.clamp(0, 8)).ms)
                    .slideY(begin: 0.04, curve: Curves.easeOutCubic);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: const PersistentCartDock(),
    );
  }

  Widget _buildBannerCard() {
    return Container(
      height: 148,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppTheme.primaryLight.withAlpha(110),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.30,
              child: AppImage(assetPath: category.bannerAsset, width: double.infinity, height: 148, borderRadius: 0),
            ),
          ),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        category.bannerTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 19, height: 1.15, fontWeight: FontWeight.w900, color: AppTheme.textPrimary),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        category.bannerSubtitle,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10.5, height: 1.3, color: AppTheme.textPrimary),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: AppImage(assetPath: category.bannerAsset, width: double.infinity, height: 148, borderRadius: 0),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildViewRateCardTile(BuildContext context) {
    return Pressable(
      scale: 0.975,
      child: GestureDetector(
        onTap: () {
          SahyakFeel.tapSelect();
          _showRateCardModal(context);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.primaryLight.withAlpha(90),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primarySoft,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppTheme.primaryBorder),
                ),
                child: Center(child: SahyakIcons.rateCard(size: 28)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('View Rate Card', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                    Text('Transparent pricing • No hidden charges', style: TextStyle(fontSize: 11.5, color: AppTheme.textSecondary)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubCategoryTile(BuildContext context, SubCategorySpec sub) {
    return Pressable(
      scale: 0.955,
      child: GestureDetector(
        onTap: () {
          SahyakFeel.press();
          Navigator.push(
            context,
            sahyakRoute(SubCategoryPricingScreen(category: category, subCategory: sub)),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.border),
            boxShadow: [
              BoxShadow(color: Colors.black.withAlpha(6), blurRadius: 5, offset: const Offset(0, 2)),
            ],
          ),
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: AppImage(
                        assetPath: sub.imageAsset,
                        width: double.infinity,
                        height: 76,
                        borderRadius: 8,
                      ),
                    ),
                    if (sub.id.endsWith('_consult'))
                      Positioned(
                        right: 4,
                        top: 4,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFA7F3D0)),
                          ),
                          child: SahyakIcons.siteInspection(size: 16),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                sub.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11.5,
                  height: 1.15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRateCardModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.82),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${category.title} Rate Card', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                const Text(
                  'Fixed inspection & labor charges · Spares billed at MRP',
                  style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                ),
                const SizedBox(height: 12),
                ...category.rateCardLines.map(
                  (line) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(line.itemName, style: const TextStyle(fontSize: 13.5, color: AppTheme.textPrimary))),
                        Text(line.rateLabel, style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppTheme.primaryDark)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const IncludedExcludedCard(showInspectionAdjustment: true, compact: true),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Close Rate Card'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
