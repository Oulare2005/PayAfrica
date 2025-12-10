import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'features/auth/login_page.dart';

class PayGuineApp extends StatelessWidget {
  const PayGuineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PayGuinée',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,   // ✅ suit le thème du téléphone
      home: const LoginPage(),
    );
  }
}
