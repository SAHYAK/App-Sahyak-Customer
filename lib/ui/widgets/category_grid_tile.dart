import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Prime category bento card for the 2x2 Customer Home grid:
/// Spacious elevated white card + full-width craft visual + bold title + concise subtitle.
class CategoryGridTile extends StatelessWidget {
  final String title;
  final String tagline;
  final String imageAsset;
  final String iconKey;
  final VoidCallback onTap;

  const CategoryGridTile({
    super.key,
    required this.title,
    this.tagline = '',
    required this.imageAsset,
    required this.iconKey,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      scale: 0.96,
      child: GestureDetector(
        onTap: () {
          SahyakFeel.press();
          onTap();
        },
        child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(8),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppImage(
                assetPath: imageAsset,
                width: double.infinity,
                height: 78,
                borderRadius: 10,
                hasBorder: false,
              ),
            ),
            const SizedBox(height: 7),
            Row(
              children: [
                SahyakIcons.forTrade(iconKey, size: 17),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.display(size: 13.5, weight: FontWeight.w800),
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 11, color: AppTheme.primaryDark),
              ],
            ),
            if (tagline.isNotEmpty) ...[
              const SizedBox(height: 1),
              Text(
                tagline,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.body(size: 11, color: AppTheme.textSecondary),
              ),
            ],
            ],
          ),
        ),
      ),
    );
  }
}
