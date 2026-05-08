import 'package:flutter/material.dart';

import '../features/auth/presentation/login_screen.dart';
import 'app_theme.dart';

class UneApp extends StatelessWidget {
  const UneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UNE Lectores',
      theme: buildAppTheme(),
      home: const LoginScreen(),
    );
  }
}
