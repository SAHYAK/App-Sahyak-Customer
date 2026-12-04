import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

Future<Database>? _dbFuture;

/// Open local SQLite storage. Call from `main()` before `runApp`.
Future<void> initLocalDb() async {
  await getLocalDb();
}

/// Returns the singleton local SQLite database for `App-Sahyak-Customer` (Schema v2: Supabase-parity ready).
Future<Database> getLocalDb() {
  return _dbFuture ??= _openCustomerDatabase();
}

Future<Database> _openCustomerDatabase() async {
  final dbDir = await getDatabasesPath();
  final dbPath = p.join(dbDir, 'sahyak_customer.db');
  return openDatabase(
    dbPath,
    version: 5,
    onCreate: (db, version) async => _createSchemaV2(db),
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 3) {
        await _migrateV1ToV2(db);
      }
      if (oldVersion < 4) {
        await _migrateLegacyCatalogSeeds(db);
      }
      if (oldVersion < 5) {
        await _migrateAddressTypos(db);
      }
    },
  );
}

Future<void> _migrateLegacyCatalogSeeds(Database db) async {
  await db.delete('cart_items');
  await db.delete(
    'bookings_cache',
    where: "id = 'BK-90482' AND payload_json LIKE '%Split AC%'",
  );
}

Future<void> _migrateAddressTypos(Database db) async {
  await db.rawUpdate(
    "UPDATE saved_addresses SET street = REPLACE(street, 'Bunglow 4', 'Bungalow 4') WHERE street LIKE '%Bunglow 4%'",
  );
}

Future<void> _createSchemaV2(Database db) async {
  await db.execute('''
    CREATE TABLE IF NOT EXISTS saved_addresses (
      id TEXT PRIMARY KEY,
      supabase_id TEXT,
      label TEXT NOT NULL,
      street TEXT NOT NULL,
      area TEXT NOT NULL,
      city TEXT NOT NULL,
      pincode TEXT NOT NULL,
      is_default INTEGER NOT NULL DEFAULT 0,
      sync_status TEXT NOT NULL DEFAULT 'SYNCED',
      updated_at_iso TEXT,
      updated_at INTEGER NOT NULL
    )
  ''');
  await db.execute('''
    CREATE TABLE IF NOT EXISTS cart_items (
      service_id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      price_inr INTEGER NOT NULL,
      quantity INTEGER NOT NULL,
      updated_at_iso TEXT,
      updated_at INTEGER NOT NULL
    )
  ''');
  await db.execute('''
    CREATE TABLE IF NOT EXISTS bookings_cache (
      id TEXT PRIMARY KEY,
      supabase_id TEXT,
      territory_code TEXT DEFAULT '401303-Virar',
      category TEXT NOT NULL,
      status TEXT NOT NULL,
      scheduled_at TEXT NOT NULL,
      total_inr INTEGER NOT NULL,
      payload_json TEXT NOT NULL,
      sync_status TEXT NOT NULL DEFAULT 'SYNCED',
      updated_at_iso TEXT,
      updated_at INTEGER NOT NULL
    )
  ''');
  await db.execute('''
    CREATE TABLE IF NOT EXISTS trade_service_requests (
      id TEXT PRIMARY KEY,
      supabase_id TEXT NOT NULL,
      trade_kind TEXT NOT NULL,
      summary TEXT NOT NULL,
      estimated_inr INTEGER NOT NULL,
      territory_code TEXT NOT NULL,
      sync_status TEXT NOT NULL DEFAULT 'PENDING',
      created_at_iso TEXT NOT NULL
    )
  ''');
  await db.execute('''
    CREATE TABLE IF NOT EXISTS service_ratings (
      invoice_number TEXT PRIMARY KEY,
      stars INTEGER NOT NULL,
      updated_at_iso TEXT NOT NULL
    )
  ''');
}

Future<void> _migrateV1ToV2(Database db) async {
  const statements = [
    "ALTER TABLE saved_addresses ADD COLUMN supabase_id TEXT",
    "ALTER TABLE saved_addresses ADD COLUMN sync_status TEXT NOT NULL DEFAULT 'SYNCED'",
    "ALTER TABLE saved_addresses ADD COLUMN updated_at_iso TEXT",
    "ALTER TABLE cart_items ADD COLUMN updated_at_iso TEXT",
    "ALTER TABLE bookings_cache ADD COLUMN supabase_id TEXT",
    "ALTER TABLE bookings_cache ADD COLUMN territory_code TEXT DEFAULT '401303-Virar'",
    "ALTER TABLE bookings_cache ADD COLUMN sync_status TEXT NOT NULL DEFAULT 'SYNCED'",
    "ALTER TABLE bookings_cache ADD COLUMN updated_at_iso TEXT",
  ];
  for (final sql in statements) {
    try {
      await db.execute(sql);
    } catch (_) {
      // Column already exists if previously migrated
    }
  }
  await _createSchemaV2(db);
}
