import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/support_warranty_screen.dart';

/// Digital GST Tax Invoice & Warranty Card Sub-Screen.
/// Follows UI Anti-Chaos Protocol: clean tabular breakdown, zero fluff, 1 primary action.
class InvoiceDetailScreen extends StatelessWidget {
  final String bookingTitle;
  final String invoiceNumber;
  final String date;
  final int baseAmount;
  final int taxes;
  final String technicianName;
  final bool isWarrantyActive;

  const InvoiceDetailScreen({
    super.key,
    required this.bookingTitle,
    required this.invoiceNumber,
    required this.date,
    required this.baseAmount,
    required this.taxes,
    required this.technicianName,
    this.isWarrantyActive = true,
  });

  int get _total => baseAmount + taxes;

  String _formattedInvoiceText() {
    return [
      'SAHYAK TRADES OS — TAX INVOICE',
      'Invoice: $invoiceNumber · Date: $date · GSTIN: 27AABCS1234F1Z8',
      'Service: $bookingTitle',
      'Base: ₹$baseAmount · 18% GST: ₹$taxes · Paid via UPI: ₹$_total',
      'Technician: $technicianName (${isWarrantyActive ? '30-Day Warranty Active' : 'Warranty Expired'})',
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Tax Invoice & Warranty'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            tooltip: 'Share GST Invoice',
            onPressed: () => DeviceIntentBridge.shareWithFallback(
              context,
              subject: 'Sahyak GST Invoice $invoiceNumber',
              text: _formattedInvoiceText(),
              fallbackNotice: 'GST Invoice $invoiceNumber copied cleanly.',
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInvoiceHeader(),
            const SizedBox(height: 14),
            _buildServiceTable(),
            const SizedBox(height: 14),
            _buildWarrantyCard(context),
            const SizedBox(height: 14),
            _buildTechnicianSignoff(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            border: Border(top: BorderSide(color: AppTheme.border)),
          ),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.primary,
              minimumSize: const Size.fromHeight(48),
            ),
            icon: const Icon(Icons.receipt_long_rounded, size: 18),
            label: const Text('Copy GST Invoice'),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: _formattedInvoiceText()));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('GST Invoice $invoiceNumber copied cleanly.'),
                  backgroundColor: AppTheme.verifiedGreenDark,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInvoiceHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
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
              const Text('SAHYAK TRADES OS', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1.1, color: AppTheme.primaryDark)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                child: const Text('PAID VIA UPI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: AppTheme.verifiedGreenDark)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(invoiceNumber, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
          Text('Issued: $date · GSTIN: 27AABCS1234F1Z8', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const Divider(height: 16, color: AppTheme.border),
          const Text('Billed To: Rajesh Patil', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppTheme.textPrimary)),
          const Text('A-402, Gokul Horizon, Bolinj, Virar West · 401303', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildServiceTable() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Line Item Details', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _buildTableRow(bookingTitle, '₹$baseAmount'),
          _buildTableRow('Genuine OEM Consumables & Safe Disposal', 'Included'),
          _buildTableRow('18% GST (CGST 9% + SGST 9%)', '₹$taxes'),
          const Divider(height: 16, color: AppTheme.border),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Amount Paid', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
              Text('₹$_total', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppTheme.primaryDark)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow(String title, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary))),
          Text(price, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textPrimary)),
        ],
      ),
    );
  }

  Widget _buildWarrantyCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isWarrantyActive ? const Color(0xFFECFDF5) : AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: isWarrantyActive ? AppTheme.verifiedGreen : AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isWarrantyActive ? Icons.verified_user_rounded : Icons.info_outline_rounded,
                color: isWarrantyActive ? AppTheme.verifiedGreenDark : AppTheme.textMuted,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isWarrantyActive ? '30-Day Free Rework Guarantee Active' : 'Warranty Coverage Expired',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    color: isWarrantyActive ? AppTheme.verifiedGreenDark : AppTheme.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            isWarrantyActive
                ? 'If the same issue reoccurs within 30 days, a senior master technician will revisit and fix it with zero extra fee.'
                : 'Warranty expired after 30 days from job completion date.',
            style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
          ),
          if (isWarrantyActive) ...[
            const SizedBox(height: 10),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(40),
                foregroundColor: AppTheme.verifiedGreenDark,
                side: const BorderSide(color: AppTheme.verifiedGreenDark),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SupportWarrantyScreen(bookingTitle: bookingTitle)),
                );
              },
              child: const Text('Claim Free Warranty Rework'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTechnicianSignoff() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppTheme.primaryLight,
            child: const Icon(Icons.person_rounded, color: AppTheme.primaryDark, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Serviced by: $technicianName', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
                const Text('Police & Aadhaar KYC Verified · Virar Operating Hub', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
