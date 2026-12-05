import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'routes.dart';

class LeMaSinApp extends StatelessWidget {
  const LeMaSinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LeMaSin',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark, // Dark Mode default per Figma Make design & prompt instruction
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AppRoutes.welcome,
      routes: AppRoutes.routes,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
