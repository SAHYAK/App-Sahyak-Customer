import 'package:flutter/material.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Horizontal showcase portrait card matching Chayan-Karo's exact category strips:
/// Portrait photo card + warm Amber-tinted bottom label band.
class ServicePortraitCard extends StatelessWidget {
  final String label;
  final String imageAsset;
  final VoidCallback onTap;

  const ServicePortraitCard({
    super.key,
    required this.label,
    required this.imageAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 132,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: AppImage(
                assetPath: imageAsset,
                width: 132,
                height: 140,
                borderRadius: 0,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              color: AppTheme.primaryLight.withAlpha(180),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Most used services" compact horizontal card matching Chayan-Karo (`Light_02_home_feed_promos_scrolled.png`).
class MostUsedServiceCard extends StatelessWidget {
  final ServiceItemSpec service;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onDecrement;
  final VoidCallback onCardTap;

  const MostUsedServiceCard({
    super.key,
    required this.service,
    required this.quantity,
    required this.onAdd,
    required this.onDecrement,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: SizedBox(
        width: 136,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppImage(
              assetPath: service.imageAsset,
              width: 136,
              height: 122,
              borderRadius: 12,
            ),
            const SizedBox(height: 6),
            Text(
              service.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.2,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Icon(
                  service.isNew ? Icons.new_releases_outlined : Icons.star_rounded,
                  size: 13,
                  color: AppTheme.textMuted,
                ),
                const SizedBox(width: 3),
                Text(
                  service.isNew ? 'New' : '${service.rating}',
                  style: const TextStyle(fontSize: 11, color: AppTheme.textMuted, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                quantity == 0
                    ? GestureDetector(
                        onTap: onAdd,
                        child: Container(
                          width: 34,
                          height: 30,
                          decoration: BoxDecoration(
                            color: AppTheme.surface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.primary, width: 1.4),
                          ),
                          child: const Icon(Icons.add_rounded, size: 18, color: AppTheme.primaryDark),
                        ),
                      )
                    : Container(
                        height: 30,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.primary, width: 1.2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: onDecrement,
                              child: const Icon(Icons.remove, size: 14, color: AppTheme.primaryDark),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: Text(
                                '$quantity',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.primaryDark),
                              ),
                            ),
                            GestureDetector(
                              onTap: onAdd,
                              child: const Icon(Icons.add, size: 14, color: AppTheme.primaryDark),
                            ),
                          ],
                        ),
                      ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              service.price == 0 ? 'FREE' : '₹${service.price}',
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
