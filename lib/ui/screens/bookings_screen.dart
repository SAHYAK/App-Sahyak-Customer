import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';

/// Bookings History & Active Jobs Screen.
/// Follows UI Anti-Chaos Protocol: State + direct action, clean token lines, 1 primary action.
class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> with SingleTickerProviderStateMixin {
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
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('My Bookings'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryDark,
          unselectedLabelColor: AppTheme.textMuted,
          indicatorColor: AppTheme.primary,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          tabs: const [
            Tab(text: 'Active (1)'),
            Tab(text: 'Completed (2)'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActiveTab(context),
          _buildCompletedTab(),
        ],
      ),
    );
  }

  Widget _buildActiveTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OrderTrackingScreen()),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              border: Border.all(color: AppTheme.primary.withAlpha(100), width: 1.5),
              boxShadow: [
                BoxShadow(color: Colors.black.withAlpha(6), blurRadius: 6, offset: const Offset(0, 2)),
              ],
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
                      child: const Text('ARRIVING IN 18 MIN', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: AppTheme.primaryDark)),
                    ),
                    const Text('OTP: 8341', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: AppTheme.primaryDark)),
                  ],
                ),
                const SizedBox(height: 10),
                const Text('Split AC Deep Jet Cleaning (1x)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppTheme.textPrimary)),
                const SizedBox(height: 4),
                const Text('Ramesh Sharma · Master HVAC · ₹548', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded, size: 14, color: AppTheme.textMuted),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text('Virar West · Bolinj Road', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    ),
                    const Text('Track Live →', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.primaryDark)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCompletedTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildCompletedCard(
          title: 'Main MCB Breaker Replacement',
          tokenLine: '12 Nov 2026 · Sanjay Verma · ₹349',
          warrantyToken: 'Warranty Active (18 days)',
        ),
        const SizedBox(height: 12),
        _buildCompletedCard(
          title: 'RO Water Purifier Filter Swap',
          tokenLine: '28 Oct 2026 · Amit Kadam · ₹650',
          warrantyToken: 'Warranty Expired',
          isExpired: true,
        ),
      ],
    );
  }

  Widget _buildCompletedCard({
    required String title,
    required String tokenLine,
    required String warrantyToken,
    bool isExpired = false,
  }) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isExpired ? AppTheme.surfaceMuted : AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  warrantyToken,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isExpired ? AppTheme.textMuted : AppTheme.verifiedGreenDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(tokenLine, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
        ],
      ),
    );
  }
}
