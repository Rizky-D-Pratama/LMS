import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_button.dart';
import '../../app/routes.dart';

class DashboardPlaceholderScreen extends StatelessWidget {
  final String email;
  final String role;

  const DashboardPlaceholderScreen({
    super.key,
    this.email = 'user@domain.ac.id',
    this.role = 'Student',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('LeMaSin Dashboard'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.welcome,
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome Banner Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryDark, AppColors.active],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'ROLE: ${role.toUpperCase()}',
                        style: AppTypography.eyebrow.copyWith(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Welcome,',
                      style: AppTypography.h3.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      email,
                      style: AppTypography.h2.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'UI Foundation Status',
                style: AppTypography.h2.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'LeMaSin authentication flow and UI foundation are successfully configured. Next phase: Dashboard, Courses, Tasks, Assessment, Attendance, and Admin features.',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.darkMuted,
                ),
              ),
              const SizedBox(height: 24),

              // Summary Info Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.darkBorder, width: 1),
                ),
                child: const Column(
                  children: [
                    _InfoRow(
                      icon: Icons.check_circle_outline,
                      iconColor: AppColors.success,
                      title: 'Minimal Auth Flow',
                      subtitle: 'Login, Student Reg, Lecturer Reg, Forgot Password',
                    ),
                    Divider(height: 24),
                    _InfoRow(
                      icon: Icons.palette_outlined,
                      iconColor: AppColors.active,
                      title: 'Design Tokens',
                      subtitle: 'Dark Mode (default) & Light Mode ready',
                    ),
                    Divider(height: 24),
                    _InfoRow(
                      icon: Icons.gavel_outlined,
                      iconColor: AppColors.warning,
                      title: 'LMS Business Rules',
                      subtitle: 'Aligned with technical spec and UI Blueprint',
                    ),
                  ],
                ),
              ),

              const Spacer(),

              AppButton(
                text: 'Logout to Welcome Screen',
                variant: AppButtonVariant.outline,
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.welcome,
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.label.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                subtitle,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.darkMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
