# Handoff — SQLite v2 Parity & Trade CTA Bookings (`App-Sahyak-Customer`)

- **Task Path:** `App-Sahyak-Customer/Work-Agents/Tasks/001-020/005-sqlite-v2-parity-and-trade-bookings/1-sqlite-v2-and-cta-bookings`
- **Status:** Done
- **Key Files:**
  - `lib/data/local_db_setup.dart` (version 2 with `supabase_id`, `sync_status`, `updated_at_iso`, `territory_code`, `trade_service_requests`, and `onUpgrade`)
  - `lib/data/mappers/customer_storage_mapper.dart`, `lib/state/customer_session_provider.dart` (`placeTradeBooking`)
  - `lib/ui/widgets/pro_trade_desks_strip.dart` (`148` tile width), `lib/ui/screens/{facility_amc_screen,solar_subsidy_screen,solar_epc_detail_screen}.dart`
  - `test/widget_test.dart`
- **Verification:** `node scripts/check-size.mjs` (`PASS file sizes: 61 files, 0 on a ceiling`), `flutter analyze` (`No issues found!`), `flutter test` (`16/16 All tests passed!`), hardware launch verified on `RZCW21KSQPN`.
