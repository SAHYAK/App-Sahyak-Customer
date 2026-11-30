import 'package:hive_flutter/hive_flutter.dart';

/// Open local storage. Call from `main()` before `runApp`.
///
/// Register Hive adapters and open boxes in the **first persistence packet**.
/// Do not open boxes from `ui/` or `features/`.
Future<void> initLocalDb() async {
  await Hive.initFlutter();
}
