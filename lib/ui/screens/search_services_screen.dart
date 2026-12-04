import 'package:flutter/material.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/catalog_search.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/screens/sub_category_pricing_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Instant Search Screen with Trending searches chips & token/intent-matched
/// cards across all 4 core trades, SKUs, and sub-categories.
class SearchServicesScreen extends StatefulWidget {
  const SearchServicesScreen({super.key});

  @override
  State<SearchServicesScreen> createState() => _SearchServicesScreenState();
}

class _SearchServicesScreenState extends State<SearchServicesScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyQuery(String val) {
    _controller.value = TextEditingValue(
      text: val,
      selection: TextSelection.collapsed(offset: val.length),
    );
    setState(() => _query = val);
  }

  @override
  Widget build(BuildContext context) {
    final hits = CatalogSearch.search(_query);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchHeader(context),
            Expanded(
              child: _query.trim().isEmpty ? _buildTrendingView() : _buildResultsList(hits),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.primary),
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left_rounded, size: 26, color: AppTheme.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: TextField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: (val) => setState(() => _query = val),
                decoration: const InputDecoration(
                  hintText: 'Look For Services',
                  hintStyle: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            if (_query.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 20, color: AppTheme.textMuted),
                onPressed: () {
                  SahyakFeel.serviceRemoved();
                  _applyQuery('');
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendingView() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trending searches',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: kTrendingSearchTags.map((tag) {
              return Pressable(
                scale: 0.95,
                child: GestureDetector(
                  onTap: () {
                    SahyakFeel.tapSelect();
                    _applyQuery(tag);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTheme.textMuted.withAlpha(110)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _trendingTagIcon(tag),
                        const SizedBox(width: 8),
                        Text(
                          tag,
                          style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500, color: AppTheme.textPrimary),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _trendingTagIcon(String tag) {
    switch (tag.toLowerCase()) {
      case 'plumbing':
        return SahyakIcons.plumbing(size: 17);
      case 'electrician':
        return SahyakIcons.electrician(size: 17);
      case 'carpenter':
        return SahyakIcons.carpenter(size: 17);
      case 'masonry work':
        return SahyakIcons.masonry(size: 17);
      default:
        return SahyakIcons.popularFlame(size: 17);
    }
  }

  Widget _buildResultsList(List<SearchCatalogHit> items) {
    if (items.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 12),
          const Icon(Icons.search_off_rounded, size: 40, color: AppTheme.textMuted),
          const SizedBox(height: 10),
          const Text(
            'No exact match found',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 6),
          const Text(
            'No worries — a verified specialist will diagnose and quote upfront.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
          ),
          const SizedBox(height: 16),
          _buildInspectionFallbackCard(context),
          const SizedBox(height: 14),
          Center(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(180, 40),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onPressed: () => _applyQuery(''),
              child: const Text('Show Trending Searches'),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length + 2,
      separatorBuilder: (_, idx) => SizedBox(height: idx == 0 ? 10 : 12),
      itemBuilder: (context, idx) {
        if (idx == 0) {
          return Text(
            '${items.length} matching ${items.length == 1 ? 'service' : 'services'}',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppTheme.textSecondary),
          );
        }
        if (idx == items.length + 1) {
          return _buildInspectionFallbackCard(context);
        }
        final hit = items[idx - 1];
        return Pressable(
          scale: 0.98,
          child: GestureDetector(
            onTap: () {
              SahyakFeel.press();
              _openHit(context, hit);
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.border),
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(6), blurRadius: 6, offset: const Offset(0, 2)),
                ],
              ),
              child: Row(
                children: [
                  AppImage(assetPath: hit.imageAsset, width: 82, height: 82, borderRadius: 10),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryLight.withAlpha(115),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            hit.category.title,
                            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppTheme.primaryDark),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hit.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                        ),
                      const SizedBox(height: 3),
                      Text(
                        hit.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        hit.price == 0 ? '₹0 Free Survey' : '₹${hit.price}',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.primaryDark),
                      ),
                    ],
                  ),
                ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInspectionFallbackCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight.withAlpha(110),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.primary.withAlpha(110)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SahyakIcons.siteInspection(size: 20),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  "Can't find your exact issue? Book a ₹99 Trade Inspection.",
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            '100% adjusted into your final repair bill if you proceed.',
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppTheme.verifiedGreenDark),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kAllCategories.map((cat) {
              return ActionChip(
                avatar: SahyakIcons.forTrade(cat.id, size: 15),
                label: Text('${cat.title} · ₹99', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                backgroundColor: AppTheme.surface,
                side: const BorderSide(color: AppTheme.border),
                onPressed: () {
                  final consultSub = cat.subCategories.firstWhere(
                    (s) => s.id.endsWith('_consult'),
                    orElse: () => cat.subCategories.first,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SubCategoryPricingScreen(
                        category: cat,
                        subCategory: consultSub,
                        initialExtraService: ServiceItemSpec(
                          id: 'inspect_${cat.id}',
                          categoryId: cat.id,
                          subCategoryId: consultSub.id,
                          title: '${cat.title} Trade Inspection',
                          price: 99,
                          rating: cat.rating,
                          durationLabel: '30min',
                          imageAsset: consultSub.imageAsset,
                          description: 'On-site inspection & upfront quote; ₹99 adjusted into repair bill.',
                          bullets: const ['₹99 adjusted if repair proceeds', 'Upfront written MRP & labor estimate'],
                        ),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  void _openHit(BuildContext context, SearchCatalogHit hit) {
    final extra = hit.service == null
        ? ServiceItemSpec(
            id: 'sub_${hit.subCategory.id}',
            categoryId: hit.category.id,
            subCategoryId: hit.subCategory.id,
            title: hit.title,
            price: hit.price,
            rating: hit.category.rating,
            durationLabel: '45min',
            imageAsset: hit.imageAsset,
            description: 'Standard ${hit.title} service by Sahyak background-verified crew.',
            bullets: const ['Task-matched tool kit & inspection included', 'Digital GST invoice after completion'],
          )
        : null;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SubCategoryPricingScreen(
          category: hit.category,
          subCategory: hit.subCategory,
          initialFocusServiceId: hit.service?.id ?? extra?.id,
          initialExtraService: extra,
        ),
      ),
    );
  }
}
