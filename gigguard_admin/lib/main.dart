import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/admin_home_screen.dart';
import 'theme/admin_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: GigGuardAdminApp()));
}

class GigGuardAdminApp extends StatelessWidget {
  const GigGuardAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GigGuard Admin',
      theme: adminDarkTheme(),
      home: const AdminHomeScreen(),
    );
  }
}
