import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_button.dart';
import '../../app/routes.dart';
import 'auth_header_logo.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Top Header Logo
                const AuthHeaderLogo(),
                const SizedBox(height: 27),

                // Main Auth Card (Max Width 440px like Figma Make)
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.darkCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.darkBorder, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Icon Graphic Box
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: const Color(0xFF203454),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: const Icon(
                            Icons.school_outlined,
                            size: 46,
                            color: Color(0xFF7EB0FF),
                          ),
                        ),
                        const SizedBox(height: 20),

                        Text(
                          'Welcome to LeMaSin',
                          textAlign: TextAlign.center,
                          style: AppTypography.h1.copyWith(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),

                        Text(
                          'Integrated learning platform for students and lecturers. Manage courses, assignments, and attendance.',
                          textAlign: TextAlign.center,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.darkMuted,
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Login Button
                        AppButton(
                          text: 'Login',
                          trailingIcon: Icons.arrow_forward_rounded,
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.login);
                          },
                        ),
                        const SizedBox(height: 12),

                        // Create Account Button
                        AppButton(
                          text: 'Create Account',
                          variant: AppButtonVariant.secondary,
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.roleSelection);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Footer Text
                Text(
                  'LeMaSin · Learning Management System',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.darkSubtext,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
