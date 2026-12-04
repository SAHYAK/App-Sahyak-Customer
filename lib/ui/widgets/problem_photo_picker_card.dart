import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Optional problem photo & issue note card at Checkout / Slot Booking
/// so specialists arrive on visit #1 with exact matching spares.
class ProblemPhotoPickerCard extends StatefulWidget {
  final String selectedAsset;
  final String noteText;
  final ValueChanged<String> onPhotoChanged;
  final ValueChanged<String> onNoteChanged;

  const ProblemPhotoPickerCard({
    super.key,
    required this.selectedAsset,
    required this.noteText,
    required this.onPhotoChanged,
    required this.onNoteChanged,
  });

  @override
  State<ProblemPhotoPickerCard> createState() => _ProblemPhotoPickerCardState();
}

class _ProblemPhotoPickerCardState extends State<ProblemPhotoPickerCard> {
  late final TextEditingController _noteCtrl;

  static const List<({String label, String asset})> _presets = [
    (label: 'Leaking Pipe / Valve', asset: 'assets/images/services/plumbing_concealed_pipe_leak.jpg'),
    (label: 'Tripped MCB / Panel', asset: 'assets/images/services/electrician_mcb_replacement.jpg'),
    (label: 'Cupboard Hinge / Lock', asset: 'assets/images/services/carpenter_cupboard_hinge_channel.jpg'),
    (label: 'Loose / Cracked Tile', asset: 'assets/images/services/masonry_tile_marble_laying.jpg'),
  ];

  @override
  void initState() {
    super.initState();
    _noteCtrl = TextEditingController(text: widget.noteText);
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  void _openPhotoSelector(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Attach Site Issue Photo', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            const Text(
              'Helps your assigned specialist bring matching spindles, MCBs, or fasteners on the first visit.',
              style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 14),
            ..._presets.map(
              (p) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: AppImage(assetPath: p.asset, width: 44, height: 44, borderRadius: 8),
                title: Text(p.label, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                trailing: widget.selectedAsset == p.asset
                    ? const Icon(Icons.check_circle_rounded, color: AppTheme.verifiedGreen)
                    : const Icon(Icons.add_photo_alternate_outlined, color: AppTheme.primaryDark),
                onTap: () {
                  widget.onPhotoChanged(p.asset);
                  Navigator.pop(ctx);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = widget.selectedAsset.isNotEmpty;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.photo_camera_outlined, size: 19, color: AppTheme.primaryDark),
              const SizedBox(width: 8),
              const Expanded(
                child: Text('Problem Photo & Note (Optional)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
              ),
              TextButton(
                style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: EdgeInsets.zero),
                onPressed: () => _openPhotoSelector(context),
                child: Text(
                  hasPhoto ? 'Change Photo' : '+ Attach Photo',
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: AppTheme.primaryDark),
                ),
              ),
            ],
          ),
          if (hasPhoto) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.verifiedGreenBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.verifiedGreen.withAlpha(70)),
              ),
              child: Row(
                children: [
                  AppImage(assetPath: widget.selectedAsset, width: 44, height: 44, borderRadius: 8),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Issue photo attached · Shared with specialist for parts prep',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppTheme.verifiedGreenDark),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 18, color: AppTheme.textMuted),
                    onPressed: () => widget.onPhotoChanged(''),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 8),
          TextField(
            controller: _noteCtrl,
            onChanged: widget.onNoteChanged,
            maxLines: 1,
            style: const TextStyle(fontSize: 12.5),
            decoration: InputDecoration(
              hintText: 'Add a short note (e.g., Sink hot tap dripping, 16A MCB trips)',
              hintStyle: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              filled: true,
              fillColor: AppTheme.surfaceMuted,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppTheme.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppTheme.border),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
