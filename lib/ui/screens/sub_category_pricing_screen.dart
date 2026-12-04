import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/cart_summary_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/included_excluded_card.dart';
import 'package:sahyak_customer/ui/widgets/persistent_cart_dock.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Sub-Category Service Pricing & "+ Add" List cloned directly from Chayan-Karo `store_screen_03.png`.
/// Displays crisp white item cards with photo, expandable chevron, rating/duration, price, "+ Add" / stepper & Addons section.
class SubCategoryPricingScreen extends ConsumerStatefulWidget {
  final ServiceCategorySpec category;
  final SubCategorySpec subCategory;
  final String? initialFocusServiceId;
  final ServiceItemSpec? initialExtraService;

  const SubCategoryPricingScreen({
    super.key,
    required this.category,
    required this.subCategory,
    this.initialFocusServiceId,
    this.initialExtraService,
  });

  @override
  ConsumerState<SubCategoryPricingScreen> createState() => _SubCategoryPricingScreenState();
}

class _SubCategoryPricingScreenState extends ConsumerState<SubCategoryPricingScreen> {
  final Set<String> _expandedIds = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialFocusServiceId != null) {
      _expandedIds.add(widget.initialFocusServiceId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(customerSessionProvider);

    final matching = kAllServices.where((s) => !s.isAddon && s.categoryId == widget.category.id).toList()
      ..sort((a, b) {
        final aMatch = a.subCategoryId == widget.subCategory.id ? 0 : 1;
        final bMatch = b.subCategoryId == widget.subCategory.id ? 0 : 1;
        return aMatch.compareTo(bMatch);
      });
    if (widget.initialExtraService != null &&
        !widget.initialExtraService!.isAddon &&
        matching.every((s) => s.id != widget.initialExtraService!.id)) {
      matching.insert(0, widget.initialExtraService!);
    }
    if (widget.initialFocusServiceId != null) {
      final idx = matching.indexWhere((s) => s.id == widget.initialFocusServiceId);
      if (idx > 0) {
        final focused = matching.removeAt(idx);
        matching.insert(0, focused);
      }
    }
    final primaryList = matching.isNotEmpty
        ? matching
        : [
            ServiceItemSpec(
              id: 'dyn_${widget.subCategory.id}',
              categoryId: widget.category.id,
              subCategoryId: widget.subCategory.id,
              title: widget.subCategory.title,
              price: 399,
              rating: 4.8,
              durationLabel: '45min',
              imageAsset: widget.subCategory.imageAsset,
              description: 'Standard ${widget.subCategory.title} service by Sahyak background-verified professional.',
              bullets: const ['Standard inspection & tool kit included', 'Digital GST invoice after completion'],
            ),
          ];

    final addons = kAllServices
        .where((s) => s.isAddon && s.categoryId == widget.category.id)
        .toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        title: Text(widget.subCategory.title, style: AppTheme.display(size: 17.5, weight: FontWeight.w800)),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: SahyakIcons.serviceBag(size: 24),
                onPressed: () {
                  SahyakFeel.press();
                  Navigator.push(context, sahyakRoute(const CartSummaryScreen()));
                },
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
          const SizedBox(width: 6),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          IncludedExcludedCard(
            showInspectionAdjustment: widget.subCategory.id.endsWith('_consult'),
            compact: true,
          ),
          const SizedBox(height: 12),
          ...primaryList.map((srv) => _buildServiceItemCard(srv, session.quantityOf(srv.id))),
          if (addons.isNotEmpty) ...[
            const SizedBox(height: 10),
            const Text('Addons', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
            const SizedBox(height: 10),
            ...addons.map((srv) => _buildServiceItemCard(srv, session.quantityOf(srv.id))),
          ],
          const SizedBox(height: 24),
        ],
      ),
      bottomNavigationBar: const PersistentCartDock(),
    );
  }

  Widget _buildServiceItemCard(ServiceItemSpec srv, int qty) {
    final isExpanded = _expandedIds.contains(srv.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppImage(assetPath: srv.imageAsset, width: 76, height: 76, borderRadius: 10),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        SahyakFeel.tapSelect();
                        setState(() {
                          if (isExpanded) {
                            _expandedIds.remove(srv.id);
                          } else {
                            _expandedIds.add(srv.id);
                          }
                        });
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              srv.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                            ),
                          ),
                          Icon(
                            isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: AppTheme.textSecondary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star_outline_rounded, size: 14, color: AppTheme.primary),
                        const SizedBox(width: 3),
                        Text(
                          '${srv.rating} | ${srv.durationLabel}',
                          style: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      srv.price == 0 ? '₹0 Free' : '₹${srv.price}',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _buildAddControl(srv, qty),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: AppMotion.fastMs),
            curve: AppMotion.easeOut,
            alignment: Alignment.topCenter,
            child: isExpanded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(height: 18, color: AppTheme.border),
                      Text(srv.description, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                      if (srv.bullets.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        ...srv.bullets.map(
                          (b) => Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text('• $b', style: const TextStyle(fontSize: 11.5, color: AppTheme.textMuted)),
                          ),
                        ),
                      ],
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildAddControl(ServiceItemSpec srv, int qty) {
    final notifier = ref.read(customerSessionProvider.notifier);
    if (qty == 0) {
      return Pressable(
        scale: 0.93,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(86, 36),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            foregroundColor: AppTheme.primaryDark,
            side: BorderSide(color: AppTheme.primary, width: 1.3),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () {
            SahyakFeel.serviceAdded();
            notifier.addService(srv);
          },
          child: const Text('+ Add', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        ),
      );
    }
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.primary),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
            padding: EdgeInsets.zero,
            icon: Icon(Icons.remove, size: 15, color: AppTheme.primaryDark),
            onPressed: () {
              SahyakFeel.serviceRemoved();
              notifier.decrementService(srv.id);
            },
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 140),
            child: Text(
              '$qty',
              key: ValueKey<int>(qty),
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.primaryDark),
            ),
          ),
          IconButton(
            constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
            padding: EdgeInsets.zero,
            icon: Icon(Icons.add, size: 15, color: AppTheme.primaryDark),
            onPressed: () {
              SahyakFeel.serviceAdded();
              notifier.addService(srv);
            },
          ),
        ],
      ),
    );
  }
}
