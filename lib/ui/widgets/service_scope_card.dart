import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Visual scope card demonstrating included surfaces with photography.
/// Adheres to UI Anti-Chaos: concise token lines, clear visual evidence.
class ServiceScopeCard extends StatelessWidget {
  final String categoryId;

  const ServiceScopeCard({super.key, this.categoryId = 'plumbing'});

  List<({String label, String asset})> _scopeImages() {
    switch (categoryId) {
      case 'electrician':
        return const [
          (label: 'Fault Test', asset: 'assets/images/services/electrician_fault_inspection.jpg'),
          (label: 'MCB & Panel', asset: 'assets/images/services/electrician_mcb_replacement.jpg'),
          (label: 'Switch & Wire', asset: 'assets/images/services/electrician_switch_socket.jpg'),
        ];
      case 'carpenter':
        return const [
          (label: 'Cupboard Hinge', asset: 'assets/images/services/carpenter_cupboard_hinge_channel.jpg'),
          (label: 'Door Lock', asset: 'assets/images/services/carpenter_door_lock_handle.jpg'),
          (label: 'Alignment', asset: 'assets/images/services/carpenter_door_alignment_stopper.jpg'),
        ];
      case 'masonry':
        return const [
          (label: 'Tile & Grout', asset: 'assets/images/services/masonry_tile_marble_laying.jpg'),
          (label: 'Wall Plaster', asset: 'assets/images/services/masonry_wall_crack_plastering.jpg'),
          (label: 'Waterproof Seal', asset: 'assets/images/services/masonry_balcony_waterproofing.jpg'),
        ];
      case 'plumbing':
      default:
        return const [
          (label: 'Leak Inspect', asset: 'assets/images/services/plumbing_leakage_inspection.jpg'),
          (label: 'Tap & Mixer', asset: 'assets/images/services/plumbing_tap_mixer_fitting.jpg'),
          (label: 'Pipe & Valve', asset: 'assets/images/services/plumbing_concealed_pipe_leak.jpg'),
        ];
    }
  }

  ({String a, String b, String c, String excluded}) _scopeChecks() {
    switch (categoryId) {
      case 'electrician':
        return (
          a: 'MCB trip diagnosis & digital clamp continuity check',
          b: 'Phase-neutral polarity verification & insulation sleeve',
          c: 'Post-service load test & switchplate wipe-down',
          excluded: 'New MCB units, switches & heavy cables billed at MRP with bill',
        );
      case 'carpenter':
        return (
          a: 'Laser level plumb alignment & hinge tension tuning',
          b: 'Precision woodwork cleanup & hardware torque verify',
          c: 'Sawdust sweep-down & smooth latch test',
          excluded: 'Replacement locks, hinges & timber spares billed at MRP with bill',
        );
      case 'masonry':
        return (
          a: 'Surface preparation & polymer-modified bonding mortar',
          b: 'Stain-proof epoxy grout / elastomeric drain barrier',
          c: 'Post-cure cleanup & water slope test',
          excluded: 'Replacement tiles & granite slabs billed at MRP with bill',
        );
      case 'plumbing':
      default:
        return (
          a: 'Acoustic leak inspection & pressure-tested PTFE seal',
          b: 'CPVC/UPVC solvent welding & brass valve check',
          c: 'Post-service workspace wipe-down with zero mess',
          excluded: 'New taps, mixers & heavy fixtures billed at MRP with bill',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final images = _scopeImages();
    final checks = _scopeChecks();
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
              Expanded(child: _buildScopeItem(images[0].label, images[0].asset)),
              const SizedBox(width: 8),
              Expanded(child: _buildScopeItem(images[1].label, images[1].asset)),
              const SizedBox(width: 8),
              Expanded(child: _buildScopeItem(images[2].label, images[2].asset)),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppTheme.border),
          const SizedBox(height: 8),
          _buildCheckItem(true, checks.a),
          _buildCheckItem(true, checks.b),
          _buildCheckItem(true, checks.c),
          _buildCheckItem(false, checks.excluded),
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
