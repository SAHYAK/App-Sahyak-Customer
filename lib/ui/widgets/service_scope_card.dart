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
                child: _buildScopeItem('Indoor Coils', 'assets/images/coil_wash_inclusion.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildScopeItem('Outdoor Unit', 'assets/images/outdoor_unit_inclusion.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildScopeItem('Diagnostics', 'assets/images/appliance_repair.jpg'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppTheme.border),
          const SizedBox(height: 8),
          _buildCheckItem(true, '200 PSI jet wash of coils and blower wheel'),
          _buildCheckItem(true, 'Outdoor condenser unit wash with jacket'),
          _buildCheckItem(true, 'Post-service cleanup with zero floor stains'),
          _buildCheckItem(false, 'Freon gas refill (Rate card: ₹1,850)'),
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
