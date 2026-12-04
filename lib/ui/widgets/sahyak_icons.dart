import 'package:flutter/widgets.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_badge_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_trade_painters.dart';

/// Centralized Sahyak Architectural Duotone Vector Icon Library (`16` bespoke icons).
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
      _box(const ServiceJobBagPainter(), size);

  // Row 2: The 4 Core Trades
  static Widget plumbing({double size = 24}) =>
      _box(const PlumbingTradePainter(), size);

  static Widget electrician({double size = 24}) =>
      _box(const ElectricianTradePainter(), size);

  static Widget carpenter({double size = 24}) =>
      _box(const CarpenterTradePainter(), size);

  static Widget masonry({double size = 24}) =>
      _box(const MasonryTradePainter(), size);

  // Row 3: Trust, Pricing & City Hub Icons
  static Widget shSafe({double size = 18}) =>
      _box(const ShSafeSealPainter(), size);

  static Widget rateCard({double size = 26}) =>
      _box(const RateCardPainter(), size);

  static Widget warranty30d({double size = 16}) =>
      _box(const Warranty30dPainter(), size);

  static Widget partnerCity({double size = 24}) =>
      _box(const PartnerHubCityPainter(), size);

  // Row 4: Location, Job Scope, Inspection & Search Flame
  static Widget homePin({double size = 24}) =>
      _box(const HomeAddressPinPainter(), size);

  static Widget jobScope({double size = 16}) =>
      _box(const JobScopePlanPainter(), size);

  static Widget siteInspection({double size = 20}) =>
      _box(const SiteInspectionPainter(), size);

  static Widget popularFlame({double size = 17}) =>
      _box(const PopularServiceFlamePainter(), size);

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
}
