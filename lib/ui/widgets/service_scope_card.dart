import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Visual scope card demonstrating included surfaces with photography.
/// Adheres to UI Anti-Chaos: concise token lines, clear visual evidence.
class ServiceScopeCard extends StatelessWidget {
  const ServiceScopeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Surfaces & Inclusions', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildScopeItem('Tap & Mixer', 'assets/images/services/plumbing_tap_mixer_fitting.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildScopeItem('MCB & Panel', 'assets/images/services/electrician_mcb_replacement.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildScopeItem('Tile & Seal', 'assets/images/masonry_work.jpg'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppTheme.border),
          const SizedBox(height: 8),
          _buildCheckItem(true, 'Acoustic leak inspection & pressure-tested PTFE seal'),
          _buildCheckItem(true, 'CPVC/UPVC solvent welding & brass valve check'),
          _buildCheckItem(true, 'Post-service workspace wipe-down with zero mess'),
          _buildCheckItem(false, 'Concealed wall chisel & masonry patch (Rate card: ₹499)'),
        ],
      ),
    );
  }

  Widget _buildScopeItem(String label, String imagePath) {
    return Column(
      children: [
        AppImage(assetPath: imagePath, width: double.infinity, height: 60, borderRadius: 8),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textSecondary)),
      ],
    );
  }

  Widget _buildCheckItem(bool isIncluded, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        children: [
          Icon(
            isIncluded ? Icons.check_circle_rounded : Icons.cancel_rounded,
            size: 14,
            color: isIncluded ? AppTheme.verifiedGreen : AppTheme.textMuted,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: isIncluded ? AppTheme.textPrimary : AppTheme.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
