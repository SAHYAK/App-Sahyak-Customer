import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Clean image widget that displays local assets with smooth fallback.
/// Enforces high-contrast borders and graceful loading states.
class AppImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;
  final bool hasBorder;

  const AppImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 10.0,
    this.hasBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(borderRadius),
        border: hasBorder ? Border.all(color: AppTheme.border, width: 1) : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius > 1 ? borderRadius - 1 : 0),
        child: Image.asset(
          AppTheme.resolveAsset(assetPath),
          fit: fit,
          cacheWidth: (width != null && width!.isFinite) ? (width! * 3).round() : 480,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppTheme.primaryLight,
              child: Center(
                child: Icon(Icons.handyman_rounded, color: AppTheme.primaryDark, size: 24),
              ),
            );
          },
        ),
      ),
    );
  }
}
