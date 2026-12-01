# WALKTHROUGH: 004-trade-routes-grid-fix-and-sync / 1-routing-qa-sync

## What Was Built & Fixed
- **Exposed All 5 Trade/Solar Screens:** Created `ProTradeDesksStrip` (`lib/ui/widgets/pro_trade_desks_strip.dart`) on `HomeScreen` and `TradeDeskShortcut` (`lib/ui/widgets/trade_desk_shortcut.dart`) inside `CategoryServicesScreen` to route cleanly to `SolarSubsidyScreen`, `SolarEpcDetailScreen`, `ElectricianServiceScreen`, `PlumbingServiceScreen`, and `FacilityAmcScreen`.
- **Home Grid & Trade Row Overflows Fixed:** Adjusted `CategoryGridTile` + `home_screen.dart` (`childAspectRatio: 0.72`, `maxLines: 3`) to eliminate `Female Makeup & Hair` / `Home Appliance Repair` / `Solar Panel Installation` label ellipses; resolved narrow-width Row overflows across `home_screen.dart`, `solar_subsidy_screen.dart`, `facility_amc_screen.dart`, `solar_epc_detail_screen.dart`, `electrician_service_screen.dart`, and `plumbing_service_screen.dart`.
- **Offline-First Core Sync:** Added `CoreApiSyncClient` + `SyncedCustomerRepository` bound in `lib/di/composition_root.dart` with `INTERNET` & cleartext permissions in `AndroidManifest.xml`.

## Verification Output
- `node scripts/check-size.mjs`: `PASS file sizes: 61 files, 0 on a ceiling`
- `flutter analyze`: `No issues found!`
- `flutter test`: `14/14` passing (3 architecture boundary checks + 11 widget/E2E tests including all 5 newly wired trade screens)
- Live Samsung `RZCW21KSQPN` recapture: `01.1_home_discovery.png`, `01.1b_trade_desks_strip.png`, and `02.5_solar_subsidy_calculator.png` verified cleanly.
