import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Bento Grid Photographic Card for Trade Services.
/// Follows UI Anti-Chaos Protocol: clean image + token line + direct tap target.
class TradeCard extends StatelessWidget {
  final String title;
  final String tokenLine;
  final String imagePath;
  final String price;
  final VoidCallback onTap;

  const TradeCard({
    super.key,
    required this.title,
    required this.tokenLine,
    required this.imagePath,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppImage(assetPath: imagePath, width: double.infinity, height: 72, borderRadius: 8),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
            const SizedBox(height: 2),
            Text(tokenLine, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 6),
            Text(price, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: AppTheme.primaryDark)),
          ],
        ),
      ),
    );
  }
}
