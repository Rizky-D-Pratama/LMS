import 'package:flutter/material.dart';
import '../features/auth/welcome_screen.dart';
import '../features/auth/role_selection_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_student_screen.dart';
import '../features/auth/register_lecturer_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/dashboard/dashboard_placeholder_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String welcome = '/';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';
  static const String registerStudent = '/register-student';
  static const String registerLecturer = '/register-lecturer';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/dashboard';

  static Map<String, WidgetBuilder> get routes => {
        welcome: (context) => const WelcomeScreen(),
        roleSelection: (context) => const RoleSelectionScreen(),
        login: (context) => const LoginScreen(),
        registerStudent: (context) => const RegisterStudentScreen(),
        registerLecturer: (context) => const RegisterLecturerScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
      };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == dashboard) {
      final args = settings.arguments as Map<String, dynamic>?;
      final email = args?['email'] as String? ?? 'user@domain.ac.id';
      final role = args?['role'] as String? ?? 'Student';
      return MaterialPageRoute(
        builder: (_) => DashboardPlaceholderScreen(email: email, role: role),
        settings: settings,
      );
    }
    return null;
  }
}
