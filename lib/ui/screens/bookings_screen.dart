import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/screens/phone_otp_gateway_screen.dart';
import 'package:sahyak_customer/ui/screens/rating_review_sheet.dart';
import 'package:sahyak_customer/ui/widgets/logged_out_prompt_view.dart';

/// Bookings Screen matching Chayan-Karo `Light_03_bookings_tab_guest.png` (`Upcoming` | `Previous`)
/// plus live tracking OTP & Completed Invoices when signed in.
class BookingsScreen extends ConsumerStatefulWidget {
  const BookingsScreen({super.key});

  @override
  ConsumerState<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends ConsumerState<BookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(54),
        child: Container(
          color: AppTheme.primaryLight.withAlpha(110),
          child: SafeArea(
            bottom: false,
            child: TabBar(
              controller: _tabController,
              labelColor: AppTheme.primary,
              unselectedLabelColor: AppTheme.textMuted,
              indicatorColor: AppTheme.primary,
              indicatorWeight: 3,
              labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              tabs: const [
                Tab(text: 'Upcoming'),
                Tab(text: 'Previous'),
              ],
            ),
          ),
        ),
      ),
      body: !session.isLoggedIn
          ? LoggedOutPromptView(
              icon: Icons.confirmation_number_outlined,
              subtitle: 'View active and past bookings.',
              onLoginTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PhoneOtpGatewayScreen()),
              ),
            )
          : TabBarView(
              controller: _tabController,
              children: [
                _buildUpcomingList(context, session),
                _buildPreviousList(context, session),
              ],
            ),
    );
  }

  Widget _buildUpcomingList(BuildContext context, CustomerSessionState session) {
    return RefreshIndicator(
      color: AppTheme.primary,
      onRefresh: () => ref.read(customerSessionProvider.notifier).refreshFromCore(),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
      itemCount: session.upcomingBookings.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, idx) {
        final b = session.upcomingBookings[idx];
        return GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => OrderTrackingScreen(booking: b))),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.primary.withAlpha(110), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(4)),
                      child: Text(b.status.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: AppTheme.primaryDark)),
                    ),
                    Text('OTP: ${b.startOtp}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: AppTheme.primaryDark)),
                  ],
                ),
                const SizedBox(height: 10),
                Text(b.serviceSummary, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppTheme.textPrimary)),
                const SizedBox(height: 4),
                Text('${b.proName} · ${b.scheduledDate} · ₹${b.totalAmount}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.schedule_rounded, size: 14, color: AppTheme.textMuted),
                    const SizedBox(width: 4),
                    Expanded(child: Text(b.preferredTime, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted))),
                    const Text('Track Live →', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.primaryDark)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ),
    );
  }

  Widget _buildPreviousList(BuildContext context, CustomerSessionState session) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildPreviousCard(
          context,
          savedRating: session.invoiceRatings['INV-2026-9041'],
          title: 'Main MCB Breaker Replacement',
          tokenLine: '12 Nov 2026 · Sanjay Verma · ₹349',
          warrantyToken: 'Warranty Active (18 days)',
          invoiceNumber: 'INV-2026-9041',
          date: '12 Nov 2026',
          baseAmount: 299,
          taxes: 50,
          technicianName: 'Sanjay Verma',
          isExpired: false,
        ),
        const SizedBox(height: 12),
        _buildPreviousCard(
          context,
          savedRating: session.invoiceRatings['INV-2026-7812'],
          title: 'RO Water Purifier Filter Swap',
          tokenLine: '28 Oct 2026 · Amit Kadam · ₹650',
          warrantyToken: 'Warranty Expired',
          invoiceNumber: 'INV-2026-7812',
          date: '28 Oct 2026',
          baseAmount: 580,
          taxes: 70,
          technicianName: 'Amit Kadam',
          isExpired: true,
        ),
      ],
    );
  }

  Widget _buildPreviousCard(
    BuildContext context, {
    int? savedRating,
    required String title,
    required String tokenLine,
    required String warrantyToken,
    required String invoiceNumber,
    required String date,
    required int baseAmount,
    required int taxes,
    required String technicianName,
    bool isExpired = false,
  }) {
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: AppTheme.textPrimary))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isExpired ? AppTheme.surfaceMuted : AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  warrantyToken,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isExpired ? AppTheme.textMuted : AppTheme.verifiedGreenDark),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(tokenLine, style: const TextStyle(fontSize: 11.5, color: AppTheme.textMuted)),
          const Divider(height: 18, color: AppTheme.border),
          Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(visualDensity: VisualDensity.compact, foregroundColor: AppTheme.primaryDark, padding: EdgeInsets.zero),
                    icon: const Icon(Icons.receipt_long_rounded, size: 16),
                    label: const Text('View Invoice', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => InvoiceDetailScreen(
                          bookingTitle: title,
                          invoiceNumber: invoiceNumber,
                          date: date,
                          baseAmount: baseAmount,
                          taxes: taxes,
                          technicianName: technicianName,
                          isWarrantyActive: !isExpired,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    visualDensity: VisualDensity.compact,
                    foregroundColor: AppTheme.textSecondary,
                    side: const BorderSide(color: AppTheme.border),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  ),
                  icon: Icon(
                    savedRating != null ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 14,
                    color: savedRating != null ? const Color(0xFFF59E0B) : AppTheme.textSecondary,
                  ),
                  label: Text(
                    savedRating != null ? 'Rated $savedRating★' : 'Rate Service',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                  onPressed: () => RatingReviewSheet.show(
                    context,
                    technicianName: technicianName,
                    serviceTitle: title,
                    onSubmitted: (stars) =>
                        ref.read(customerSessionProvider.notifier).rateInvoice(invoiceNumber, stars),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
