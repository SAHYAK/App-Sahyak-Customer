import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';

/// Live 3-way brand-theme switcher inside Profile Hub:
/// Switches seamlessly between Obsidian Black, Men in Blue, and Classic Amber
/// (updating palette tokens, custom vector painters, and crew uniform imagery).
class ThemeChooserCard extends StatelessWidget {
  const ThemeChooserCard({super.key});

  static const _options = [
    (
      brand: SahyakBrandTheme.black,
      keyName: 'theme_option_black',
      title: 'Black',
      subtitle: 'Obsidian',
      badge: 'OBSIDIAN BLACK',
      swatch: Color(0xFF18181B),
      tint: Color(0xFFF4F4F5),
    ),
    (
      brand: SahyakBrandTheme.blue,
      keyName: 'theme_option_blue',
      title: 'Blue',
      subtitle: 'Men in Blue',
      badge: 'MEN IN BLUE',
      swatch: Color(0xFF2563EB),
      tint: Color(0xFFEFF6FF),
    ),
    (
      brand: SahyakBrandTheme.amber,
      keyName: 'theme_option_amber',
      title: 'Amber',
      subtitle: 'Classic',
      badge: 'CLASSIC AMBER',
      swatch: Color(0xFFD97706),
      tint: Color(0xFFFFFBEB),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SahyakBrandTheme>(
      valueListenable: AppTheme.brandNotifier,
      builder: (_, activeBrand, _) {
        final activeSpec = _options.firstWhere((o) => o.brand == activeBrand);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: AppTheme.cardDecoration(borderColor: AppTheme.border),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.palette_outlined, size: 20, color: AppTheme.primaryDark),
                  const SizedBox(width: 8),
                  Text('App Theme', style: AppTheme.display(size: 14, weight: FontWeight.w800)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      activeSpec.badge,
                      style: AppTheme.mono(size: 9.5, weight: FontWeight.w800, color: AppTheme.primaryDark),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  for (var i = 0; i < _options.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: _buildOption(
                        opt: _options[i],
                        selected: activeBrand == _options[i].brand,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _select(SahyakBrandTheme target) async {
    if (AppTheme.brand == target) return;
    SahyakFeel.tapSelect();
    await AppTheme.setBrand(target);
  }

  Widget _buildOption({
    required ({
      SahyakBrandTheme brand,
      String keyName,
      String title,
      String subtitle,
      String badge,
      Color swatch,
      Color tint,
    }) opt,
    required bool selected,
  }) {
    return Pressable(
      scale: 0.96,
      child: GestureDetector(
        key: ValueKey<String>(opt.keyName),
        onTap: () => _select(opt.brand),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: AppMotion.fastMs),
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? opt.tint : AppTheme.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? opt.swatch : AppTheme.border,
              width: selected ? 1.6 : 1.0,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: opt.swatch,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                  boxShadow: [
                    BoxShadow(color: opt.swatch.withAlpha(70), blurRadius: 6, offset: const Offset(0, 2)),
                  ],
                ),
                child: selected ? const Icon(Icons.check_rounded, size: 15, color: Colors.white) : null,
              ),
              const SizedBox(height: 6),
              Text(
                opt.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.display(
                  size: 12.5,
                  weight: FontWeight.w800,
                  color: selected ? opt.swatch : AppTheme.textPrimary,
                ),
              ),
              Text(
                opt.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 10, color: AppTheme.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
