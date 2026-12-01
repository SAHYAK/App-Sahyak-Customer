# HANDOFF: 004-trade-routes-grid-fix-and-sync / 1-routing-qa-sync

- **Surface:** `App-Sahyak-Customer`
- **Objective:** Expose all 5 standalone Trade/Solar/AMC screens into Home & Category navigation, eliminate home 4-col grid label ellipses and subscreen Row overflows, and wire offline-first `Backend-Sahyak-Core` booking sync.
- **Scope:**
  1. `ProTradeDesksStrip` (`lib/ui/widgets/pro_trade_desks_strip.dart`) + `TradeDeskShortcut` (`lib/ui/widgets/trade_desk_shortcut.dart`) routing cleanly to `SolarSubsidyScreen`, `SolarEpcDetailScreen`, `ElectricianServiceScreen`, `PlumbingServiceScreen`, and `FacilityAmcScreen`.
  2. Home 4-col grid polish (`category_grid_tile.dart`, `home_screen.dart`) + Row overflow fixes across all 5 trade screens.
  3. `CoreApiSyncClient` + `SyncedCustomerRepository` bound in `composition_root.dart` + Android cleartext local dev permission.
