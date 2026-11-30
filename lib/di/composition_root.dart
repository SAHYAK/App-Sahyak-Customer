import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bind domain ports → data implementations.
///
/// Example (first persistence packet):
/// ```dart
/// final itemRepoProvider = Provider<ItemRepository>((ref) {
///   return HiveItemRepository();
/// });
/// ```
///
/// UI and state import **this file's providers** (or a thin `state/` re-export),
/// never construct Hive boxes / HTTP clients in widgets.
const compositionRootReady = true;

// Keep a Riverpod import live so `flutter analyze` stays clean before the
// first repository exists. Delete this provider when a real bind lands.
final compositionRootProvider = Provider<bool>((ref) => compositionRootReady);
