import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';
import 'package:propflow_mobile/features/auth/screens/login_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PropFlowApp(),
    ),
  );
}

class PropFlowApp extends StatelessWidget {
  const PropFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PropFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
