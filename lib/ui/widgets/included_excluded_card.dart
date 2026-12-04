import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Shared transparent boundary card clarifying labor vs hardware spares at MRP
/// and optional ₹99 inspection adjustment into final repair billing.
class IncludedExcludedCard extends StatelessWidget {
  final bool showInspectionAdjustment;
  final bool compact;

  const IncludedExcludedCard({
    super.key,
    this.showInspectionAdjustment = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 10 : 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showInspectionAdjustment) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: AppTheme.verifiedGreenBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.verifiedGreen.withAlpha(70)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.savings_outlined, size: 16, color: AppTheme.verifiedGreenDark),
                  SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      '₹99 inspection charge is 100% adjusted into your final repair bill if you proceed.',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppTheme.verifiedGreenDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.check_circle_rounded, size: 15, color: AppTheme.verifiedGreen),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Included: Verified labor & standard consumables (PTFE tape, putty, screws, insulation sleeve)',
                  style: TextStyle(fontSize: 11.5, color: AppTheme.textPrimary, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.receipt_outlined, size: 15, color: AppTheme.textMuted),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Excluded (at MRP): Hardware fixtures & spares (mixers, MCBs, hinges, tiles) billed at MRP with bill',
                  style: TextStyle(fontSize: 11.5, color: AppTheme.textSecondary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
