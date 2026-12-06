import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/services/auth_service.dart';
import 'routes.dart';

class LeMaSinApp extends StatelessWidget {
  const LeMaSinApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = AuthService.instance.isAuthenticated;

    return MaterialApp(
      title: 'LeMaSin',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: isLoggedIn ? AppRoutes.dashboard : AppRoutes.welcome,
      routes: AppRoutes.routes,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
