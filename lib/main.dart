import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/app_identity.dart';
import 'package:sahyak_customer/data/local_db_setup.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/screens/customer_app_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalDb();
  await AppTheme.initBrand();
  await SahyakFeel.init();
  runApp(const ProviderScope(child: SahyakCustomerApp()));
}

class SahyakCustomerApp extends StatelessWidget {
  const SahyakCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SahyakBrandTheme>(
      valueListenable: AppTheme.brandNotifier,
      builder: (_, _, _) => MaterialApp(
        title: kAppDisplayName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const CustomerAppShell(),
      ),
    );
  }
}
