import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/data/repositories/sqlite_customer_repository.dart';
import 'package:sahyak_customer/domain/customer_repository.dart';

/// Bind domain ports -> data implementations.
///
/// UI and state import **this file's providers** (or a thin `state/` re-export),
/// never construct SQLite databases / HTTP clients in widgets.
final customerRepositoryProvider = Provider<CustomerRepository>(
  (ref) => SqliteCustomerRepository(),
);
