import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/screens/phone_otp_gateway_screen.dart';
import 'package:sahyak_customer/ui/screens/rating_review_sheet.dart';
import 'package:sahyak_customer/ui/widgets/booking_manage_actions.dart';
import 'package:sahyak_customer/ui/widgets/logged_out_prompt_view.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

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
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            border: Border(bottom: BorderSide(color: AppTheme.border)),
          ),
          child: SafeArea(
            bottom: false,
            child: TabBar(
              controller: _tabController,
              onTap: (_) => SahyakFeel.tapSelect(),
              labelColor: AppTheme.primaryDark,
              unselectedLabelColor: AppTheme.textMuted,
              indicatorColor: AppTheme.primary,
              indicatorWeight: 3,
              labelStyle: AppTheme.display(size: 15.5, weight: FontWeight.w800),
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
              iconWidget: SahyakIcons.bookingsTab(active: true, size: 68),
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
    final active = session.upcomingBookings.where((b) {
      final st = b.status.toLowerCase();
      return !st.contains('completed') && !st.contains('cancelled');
    }).toList();
    return RefreshIndicator(
      color: AppTheme.primary,
      onRefresh: () => ref.read(customerSessionProvider.notifier).refreshFromCore(),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
      itemCount: active.isEmpty ? 2 : active.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, idx) {
        if (idx == 0) {
          return Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: session.coreOnline ? AppTheme.verifiedGreenBg : AppTheme.surfaceMuted,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: session.coreOnline ? AppTheme.verifiedGreen.withAlpha(80) : AppTheme.border,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SahyakIcons.liveStatusSync(size: 16),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          session.coreOnline ? 'Core Live' : 'Offline Ready',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: session.coreOnline ? AppTheme.verifiedGreenDark : AppTheme.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${active.length} active',
                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppTheme.textMuted),
              ),
            ],
          );
        }
        if (active.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border),
            ),
            child: const Column(
              children: [
                Icon(Icons.check_circle_outline_rounded, size: 32, color: AppTheme.verifiedGreen),
                SizedBox(height: 8),
                Text('All bookings completed', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                SizedBox(height: 4),
                Text('Check Previous tab for invoices or pull down to refresh.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              ],
            ),
          );
        }
        final b = active[idx - 1];
        return Pressable(
          scale: 0.985,
          child: GestureDetector(
            onTap: () {
              SahyakFeel.press();
              Navigator.push(context, sahyakRoute(OrderTrackingScreen(booking: b)));
            },
            child: Container(
            padding: const EdgeInsets.all(16),
            decoration: AppTheme.cardDecoration(borderColor: AppTheme.primary.withAlpha(120), borderWidth: 1.4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(6)),
                      child: Text(b.status.toUpperCase(), style: AppTheme.mono(size: 10, weight: FontWeight.w700, color: AppTheme.primaryDark)),
                    ),
                    Text('OTP: ${b.startOtp}', style: AppTheme.mono(size: 13, weight: FontWeight.w700, color: AppTheme.primaryDark)),
                  ],
                ),
                const SizedBox(height: 10),
                Text(b.serviceSummary, style: AppTheme.display(size: 15.5, weight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('${b.proName} · ${b.scheduledDate} · ₹${b.totalAmount}', style: AppTheme.body(size: 12.5, color: AppTheme.textSecondary)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    SahyakIcons.arrivalWindow(size: 15),
                    const SizedBox(width: 5),
                    Expanded(child: Text(b.preferredTime, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted))),
                    Text('Track Live →', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.primaryDark)),
                  ],
                ),
                const SizedBox(height: 10),
                BookingManageActions(booking: b),
              ],
            ),
          ),
          ),
        )
            .animate()
            .fadeIn(duration: 210.ms, delay: (35 * idx.clamp(0, 6)).ms)
            .slideY(begin: 0.04, curve: Curves.easeOutCubic);
      },
    ),
    );
  }

  Widget _buildPreviousList(BuildContext context, CustomerSessionState session) {
    final completed = session.upcomingBookings
        .where((b) => b.status.toLowerCase().contains('completed'))
        .toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...completed.expand((b) {
          final base = (b.totalAmount * 0.85).round();
          final tax = b.totalAmount - base;
          return [
            _buildPreviousCard(
              context,
              savedRating: session.invoiceRatings[b.bookingId],
              title: b.serviceSummary,
              tokenLine: '${b.scheduledDate} · ${b.proName} · ₹${b.totalAmount}',
              statusToken: 'Paid via UPI',
              invoiceNumber: b.bookingId,
              date: b.scheduledDate,
              baseAmount: base,
              taxes: tax,
              technicianName: b.proName,
            ),
            const SizedBox(height: 12),
          ];
        }),
        _buildPreviousCard(
          context,
          savedRating: session.invoiceRatings['INV-2026-9041'],
          title: 'Main MCB Breaker Replacement',
          tokenLine: '12 Nov 2026 · Sanjay Verma · ₹349',
          statusToken: 'Paid via UPI',
          invoiceNumber: 'INV-2026-9041',
          date: '12 Nov 2026',
          baseAmount: 299,
          taxes: 50,
          technicianName: 'Sanjay Verma',
        ),
        const SizedBox(height: 12),
        _buildPreviousCard(
          context,
          savedRating: session.invoiceRatings['INV-2026-7812'],
          title: 'Under-Sink Plumbing & RO Inlet Valve Fix',
          tokenLine: '28 Oct 2026 · Amit Kadam · ₹650',
          statusToken: 'Completed',
          invoiceNumber: 'INV-2026-7812',
          date: '28 Oct 2026',
          baseAmount: 580,
          taxes: 70,
          technicianName: 'Amit Kadam',
        ),
      ],
    );
  }

  Widget _buildPreviousCard(
    BuildContext context, {
    int? savedRating,
    required String title,
    required String tokenLine,
    required String statusToken,
    required String invoiceNumber,
    required String date,
    required int baseAmount,
    required int taxes,
    required String technicianName,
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
                  color: AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  statusToken,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.verifiedGreenDark),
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
                    icon: SahyakIcons.gstInvoice(size: 16),
                    label: const Text('View Invoice', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    onPressed: () {
                      SahyakFeel.press();
                      Navigator.push(
                        context,
                        sahyakRoute(
                          InvoiceDetailScreen(
                            bookingTitle: title,
                            invoiceNumber: invoiceNumber,
                            date: date,
                            baseAmount: baseAmount,
                            taxes: taxes,
                            technicianName: technicianName,
                          ),
                        ),
                      );
                    },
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
                  icon: SahyakIcons.rateService(size: 16),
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
