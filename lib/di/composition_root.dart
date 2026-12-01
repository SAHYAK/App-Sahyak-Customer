import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/data/repositories/sqlite_customer_repository.dart';
import 'package:sahyak_customer/data/repositories/synced_customer_repository.dart';
import 'package:sahyak_customer/domain/customer_repository.dart';

/// Bind domain ports -> data implementations.
final customerRepositoryProvider = Provider<CustomerRepository>(
  (ref) => SyncedCustomerRepository(SqliteCustomerRepository()),
);
