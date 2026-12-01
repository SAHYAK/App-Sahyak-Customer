# Walkthrough — SQLite v2 Parity & Trade CTA Bookings (`App-Sahyak-Customer`)

1. Upgraded `local_db_setup.dart` to schema `version: 2`, adding Supabase Postgres parity columns (`supabase_id`, `sync_status`, `updated_at_iso`, `territory_code`) via `onUpgrade` plus `trade_service_requests`.
2. Updated `CustomerStorageMapper` to read/write the parity columns safely.
3. Added `placeTradeBooking(...)` to `CustomerSessionNotifier` and wired `FacilityAmcScreen`, `SolarSubsidyScreen`, and `SolarEpcDetailScreen` primary CTAs to persist trade/solar requests to SQLite immediately; widened `ProTradeDesksStrip` tiles to `148` dp.
