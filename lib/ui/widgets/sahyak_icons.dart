import 'package:flutter/widgets.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_auth_wallet_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_badge_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_checkout_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_help_auth_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_profile_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_tracking_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_trade_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_warranty_painters.dart';

/// Centralized Sahyak Architectural Duotone Vector Icon Library (`48` bespoke icons).
/// Keeps every navigation control, prime trade, trust badge, and search pill aligned
/// to Sahyak's Ochre Amber (`#D97706`), Charcoal Slate (`#1E293B`), and Emerald (`#059669`) palette.
class SahyakIcons {
  static Widget _box(CustomPainter painter, double size) =>
      SizedBox.square(dimension: size, child: CustomPaint(painter: painter));

  // Row 1: Bottom Navigation & Header Controls
  static Widget sahyakTab({bool active = false, double size = 24}) =>
      _box(SahyakTabPainter(active: active), size);

  static Widget bookingsTab({bool active = false, double size = 24}) =>
      _box(BookingsTabPainter(active: active), size);

  static Widget profileTab({bool active = false, double size = 24}) =>
      _box(ProfileTabPainter(active: active), size);

  static Widget serviceBag({double size = 24}) =>
      _box(ServiceJobBagPainter(), size);

  // Row 2: The 4 Core Trades
  static Widget plumbing({double size = 24}) =>
      _box(PlumbingTradePainter(), size);

  static Widget electrician({double size = 24}) =>
      _box(ElectricianTradePainter(), size);

  static Widget carpenter({double size = 24}) =>
      _box(CarpenterTradePainter(), size);

  static Widget masonry({double size = 24}) =>
      _box(MasonryTradePainter(), size);

  // Row 3: Trust, Pricing & City Hub Icons
  static Widget shSafe({double size = 18}) =>
      _box(ShSafeSealPainter(), size);

  static Widget rateCard({double size = 26}) =>
      _box(RateCardPainter(), size);

  static Widget warranty30d({double size = 16}) =>
      _box(Warranty30dPainter(), size);

  static Widget partnerCity({double size = 24}) =>
      _box(PartnerHubCityPainter(), size);

  // Row 4: Location, Job Scope, Inspection & Search Flame
  static Widget homePin({double size = 24}) =>
      _box(HomeAddressPinPainter(), size);

  static Widget jobScope({double size = 16}) =>
      _box(JobScopePlanPainter(), size);

  static Widget siteInspection({double size = 20}) =>
      _box(SiteInspectionPainter(), size);

  static Widget popularFlame({double size = 17}) =>
      _box(PopularServiceFlamePainter(), size);

  /// Maps trade / category IDs (`plumbing`, `electrician`, `carpenter`, `masonry`)
  /// directly to their bespoke trade emblem.
  static Widget forTrade(String categoryId, {double size = 22}) {
    switch (categoryId) {
      case 'electrician':
        return electrician(size: size);
      case 'carpenter':
        return carpenter(size: size);
      case 'masonry':
        return masonry(size: size);
      case 'plumbing':
      default:
        return plumbing(size: size);
    }
  }

  // Sheet 2 · Slot Booking & Checkout Controls
  static Widget morningSlot({double size = 16}) =>
      _box(MorningSlotPainter(), size);

  static Widget afternoonSlot({double size = 16}) =>
      _box(AfternoonSlotPainter(), size);

  static Widget eveningSlot({double size = 16}) =>
      _box(EveningSlotPainter(), size);

  static Widget arrivalWindow({double size = 20}) =>
      _box(ArrivalWindowPainter(), size);

  static Widget autoDispatch({double size = 20}) =>
      _box(AutoDispatchPainter(), size);

  static Widget payAfterService({double size = 22}) =>
      _box(PayAfterServicePainter(), size);

  static Widget payOnlineNow({double size = 22}) =>
      _box(PayOnlineNowPainter(), size);

  static Widget editCheckout({double size = 22}) =>
      _box(EditCheckoutPainter(), size);

  // Sheet 2 · Live Tracking, Bookings & Warranty Controls
  static Widget specialistEnRoute({double size = 24}) =>
      _box(SpecialistEnRoutePainter(), size);

  static Widget startOtpGate({double size = 22}) =>
      _box(StartOtpGatePainter(), size);

  static Widget policeVerified({double size = 15}) =>
      _box(PoliceVerifiedPainter(), size);

  static Widget liveStatusSync({double size = 20}) =>
      _box(LiveStatusSyncPainter(), size);

  static Widget whatsAppChat({double size = 18}) =>
      _box(WhatsAppChatPainter(), size);

  static Widget gstInvoice({double size = 18}) =>
      _box(GstTaxInvoicePainter(), size);

  static Widget rateService({double size = 16}) =>
      _box(RateServicePainter(), size);

  static Widget freeReworkShield({double size = 24}) =>
      _box(FreeReworkShieldPainter(), size);

  // Sheet 3 · Profile Hub, Saved Addresses, Help Desk & Auth Controls
  static Widget parentsBungalow({double size = 24}) =>
      _box(ParentsBungalowPainter(), size);

  static Widget officeClinic({double size = 24}) =>
      _box(OfficeClinicPainter(), size);

  static Widget addAddressPin({double size = 22}) =>
      _box(AddAddressPinPainter(), size);

  static Widget helpSafety({double size = 22}) =>
      _box(HelpSafetyPainter(), size);

  static Widget shareAppHub({double size = 22}) =>
      _box(ShareAppHubPainter(), size);

  static Widget shareLinkTray({double size = 18}) =>
      _box(ShareLinkTrayPainter(), size);

  static Widget copyStoreLink({double size = 18}) =>
      _box(CopyStoreLinkPainter(), size);

  static Widget logOutThreshold({double size = 20}) =>
      _box(LogOutThresholdPainter(), size);

  static Widget accountTopic({double size = 22}) =>
      _box(AccountTopicPainter(), size);

  static Widget gettingStarted({double size = 22}) =>
      _box(GettingStartedPainter(), size);

  static Widget safetyHelpline({bool inverted = true, double size = 18}) =>
      _box(SafetyHelplinePainter(inverted: inverted), size);

  static Widget dispatchDesk({bool onDark = true, double size = 18}) =>
      _box(DispatchDeskPainter(onDark: onDark), size);

  static Widget brandMark({double size = 56}) =>
      _box(BrandMarkPainter(), size);

  static Widget signInHeroCrest({double size = 72}) =>
      _box(SignInHeroCrestPainter(), size);

  static Widget privateSmsOtp({double size = 15}) =>
      _box(PrivateSmsOtpPainter(), size);

  static Widget paymentWallet({double size = 22}) =>
      _box(PaymentWalletPainter(), size);
}
