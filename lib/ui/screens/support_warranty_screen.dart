import 'package:flutter/material.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// 30-Day Free Rework Claim & Customer Support Sub-Screen.
/// Strictly follows UI Anti-Chaos Protocol:
/// 1 primary action, zero subtext virus, 100% crisp light mode.
class SupportWarrantyScreen extends StatefulWidget {
  final String bookingTitle;

  const SupportWarrantyScreen({
    super.key,
    this.bookingTitle = 'Main MCB Breaker Replacement',
  });

  @override
  State<SupportWarrantyScreen> createState() => _SupportWarrantyScreenState();
}

class _SupportWarrantyScreenState extends State<SupportWarrantyScreen> {
  int _selectedSymptomIndex = 0;
  int _selectedSlotIndex = 0;
  bool _isClaimSubmitted = false;

  final List<String> _symptoms = const [
    'Tripping again under load',
    'Sparking / Burning odor',
    'Loose terminal connection',
    'Indicator light not working',
    'Other issue requiring check',
  ];

  final List<String> _revisitSlots = const [
    'Tomorrow, 10:00 AM - 12:00 PM',
    'Tomorrow, 02:00 PM - 04:00 PM',
    'Day After, 11:00 AM - 01:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Warranty & Free Rework')),
      body: _isClaimSubmitted ? _buildSuccessView() : _buildFormView(),
      bottomNavigationBar: _isClaimSubmitted ? null : _buildPrimaryBottomDock(),
    );
  }

  Widget _buildFormView() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      children: [
        _buildWarrantyActiveBanner(),
        const SizedBox(height: 14),
        _buildBookingContextCard(),
        const SizedBox(height: 14),
        _buildSymptomSelector(),
        const SizedBox(height: 14),
        _buildRevisitSlotPicker(),
        const SizedBox(height: 14),
        _buildDirectContactStrip(),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildWarrantyActiveBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.verifiedGreen),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified_user_rounded, color: AppTheme.verifiedGreenDark, size: 24),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '30-Day Free Rework Active',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.verifiedGreenDark),
                ),
                SizedBox(height: 2),
                Text(
                  'Zero charges for technician revisit, inspection, or re-fitting.',
                  style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingContextCard() {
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
          const Text('Original Service', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.textMuted)),
          const SizedBox(height: 4),
          Text(widget.bookingTitle, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.textPrimary)),
          const SizedBox(height: 4),
          const Text('Completed on 12 Nov 2026 · Serviced by Sanjay Verma', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildSymptomSelector() {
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
          const Text('Select Observed Problem', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          ...List.generate(_symptoms.length, (idx) {
            final isSelected = _selectedSymptomIndex == idx;
            return GestureDetector(
              onTap: () => setState(() => _selectedSymptomIndex = idx),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryLight : AppTheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : AppTheme.border,
                    width: isSelected ? 1.5 : 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: isSelected ? AppTheme.primaryDark : AppTheme.textMuted,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _symptoms[idx],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRevisitSlotPicker() {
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
          const Text('Select Revisit Window', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          ...List.generate(_revisitSlots.length, (idx) {
            final isSelected = _selectedSlotIndex == idx;
            return GestureDetector(
              onTap: () => setState(() => _selectedSlotIndex = idx),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryLight : AppTheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : AppTheme.border,
                    width: isSelected ? 1.5 : 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      color: isSelected ? AppTheme.primaryDark : AppTheme.textMuted,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _revisitSlots[idx],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDirectContactStrip() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Need Urgent Help?', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textPrimary)),
                Text('Virar Hub Dispatch: 0250-2501234', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(96, 36),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              side: const BorderSide(color: AppTheme.primaryDark),
              foregroundColor: AppTheme.primaryDark,
            ),
            icon: const Icon(Icons.call, size: 14),
            label: const Text('Call Hub', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            onPressed: () => DeviceIntentBridge.dialPhoneWithFeedback(
              context,
              '+91 0250-2501234',
              'Virar Hub Dispatch',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryBottomDock() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.border, width: 1)),
      ),
      child: SafeArea(
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.buttonRadius)),
          ),
          onPressed: () => setState(() => _isClaimSubmitted = true),
          child: const Text('Book Free Revisit', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
        ),
      ),
    );
  }

  Widget _buildSuccessView() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.verifiedGreenBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.verifiedGreen, width: 2),
            ),
            child: const Icon(Icons.check_rounded, color: AppTheme.verifiedGreenDark, size: 48),
          ),
          const SizedBox(height: 18),
          const Text(
            'Free Revisit Confirmed',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 6),
          Text(
            'Revisit scheduled for ${_revisitSlots[_selectedSlotIndex]}.\nA senior technician has been assigned at zero cost.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary, height: 1.4),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              border: Border.all(color: AppTheme.border),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.primaryLight,
                  radius: 20,
                  child: Icon(Icons.engineering_rounded, color: AppTheme.primaryDark, size: 20),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Technician: Suraj Tiwari', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
                    Text('Senior Electrical Auditor · Virar Hub', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('Back to Booking'),
          ),
        ],
      ),
    );
  }
}
