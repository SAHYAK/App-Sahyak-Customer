import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';

/// Rating & Quality Review Modal Sheet.
/// Follows UI Anti-Chaos Protocol: 1 primary action, zero subtext virus, clean tag chips.
class RatingReviewSheet extends StatefulWidget {
  final String technicianName;
  final String serviceTitle;
  final ValueChanged<int>? onSubmitted;

  const RatingReviewSheet({
    super.key,
    this.technicianName = 'Ramesh Sharma',
    this.serviceTitle = 'Concealed Pipe Leak & Tap Swap',
    this.onSubmitted,
  });

  static Future<void> show(
    BuildContext context, {
    String technicianName = 'Ramesh Sharma',
    String serviceTitle = 'Concealed Pipe Leak & Tap Swap',
    ValueChanged<int>? onSubmitted,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => RatingReviewSheet(
        technicianName: technicianName,
        serviceTitle: serviceTitle,
        onSubmitted: onSubmitted,
      ),
    );
  }

  @override
  State<RatingReviewSheet> createState() => _RatingReviewSheetState();
}

class _RatingReviewSheetState extends State<RatingReviewSheet> {
  int _rating = 5;
  final Set<String> _selectedBadges = {'On-Time Arrival', 'Clean Work Area'};

  final List<String> _badges = const [
    'On-Time Arrival',
    'Clean Work Area',
    'Wore Floor Booties',
    'Explained Issue Clearly',
    'Transparent Parts Cost',
    'Polite Behavior',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Rate Service Experience', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.primaryLight,
                  radius: 18,
                  child: Icon(Icons.person_rounded, color: AppTheme.primaryDark, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.technicianName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
                      Text(widget.serviceTitle, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5, (index) {
                final starNum = index + 1;
                return IconButton(
                  icon: AnimatedScale(
                    scale: starNum <= _rating ? 1.12 : 1.0,
                    duration: const Duration(milliseconds: 160),
                    curve: Curves.elasticOut,
                    child: Icon(
                      starNum <= _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                      color: starNum <= _rating ? const Color(0xFFF59E0B) : AppTheme.textMuted,
                      size: 32,
                    ),
                  ),
                  onPressed: () {
                    SahyakFeel.tapSelect();
                    setState(() => _rating = starNum);
                  },
                );
              }),
            ),
          ),
          const SizedBox(height: 14),
          const Text('What went well?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.textSecondary)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _badges.map((badge) {
              final isSelected = _selectedBadges.contains(badge);
              return FilterChip(
                label: Text(badge, style: TextStyle(fontSize: 11, color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary)),
                selected: isSelected,
                selectedColor: AppTheme.primaryLight,
                backgroundColor: AppTheme.surface,
                side: BorderSide(color: isSelected ? AppTheme.primary : AppTheme.border),
                onSelected: (selected) {
                  SahyakFeel.tapSelect();
                  setState(() {
                    if (selected) {
                      _selectedBadges.add(badge);
                    } else {
                      _selectedBadges.remove(badge);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Pressable(
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.buttonRadius)),
              ),
              onPressed: () {
                SahyakFeel.serviceAdded();
                widget.onSubmitted?.call(_rating);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Thank you! Your feedback helps keep Sahyak standards high.')),
                );
              },
              child: const Text('Submit Feedback'),
            ),
          ),
        ],
      ),
    );
  }
}
