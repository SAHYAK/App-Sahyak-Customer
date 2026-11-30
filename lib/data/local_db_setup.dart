import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

Future<Database>? _dbFuture;

/// Open local SQLite storage. Call from `main()` before `runApp`.
///
/// Do not open databases from `ui/` or `features/`.
Future<void> initLocalDb() async {
  await getLocalDb();
}

/// Returns the singleton local SQLite database for `App-Sahyak-Customer`.
Future<Database> getLocalDb() {
  return _dbFuture ??= _openCustomerDatabase();
}

Future<Database> _openCustomerDatabase() async {
  final dbDir = await getDatabasesPath();
  final dbPath = p.join(dbDir, 'sahyak_customer.db');
  return openDatabase(
    dbPath,
    version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS saved_addresses (
          id TEXT PRIMARY KEY,
          label TEXT NOT NULL,
          street TEXT NOT NULL,
          area TEXT NOT NULL,
          city TEXT NOT NULL,
          pincode TEXT NOT NULL,
          is_default INTEGER NOT NULL DEFAULT 0,
          updated_at INTEGER NOT NULL
        )
      ''');
      await db.execute('''
        CREATE TABLE IF NOT EXISTS cart_items (
          service_id TEXT PRIMARY KEY,
          title TEXT NOT NULL,
          price_inr INTEGER NOT NULL,
          quantity INTEGER NOT NULL,
          updated_at INTEGER NOT NULL
        )
      ''');
      await db.execute('''
        CREATE TABLE IF NOT EXISTS bookings_cache (
          id TEXT PRIMARY KEY,
          category TEXT NOT NULL,
          status TEXT NOT NULL,
          scheduled_at TEXT NOT NULL,
          total_inr INTEGER NOT NULL,
          payload_json TEXT NOT NULL,
          updated_at INTEGER NOT NULL
        )
      ''');
    },
  );
}
