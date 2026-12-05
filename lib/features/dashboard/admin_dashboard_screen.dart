import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';
import '../../app/routes.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Admin Welcome Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF311018), Color(0xFF8A1E3A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF5A1E2E), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'ADMINISTRATION CONTROL',
                      style: AppTypography.eyebrow.copyWith(color: const Color(0xFFFFA0B0)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'System Administrator Workstation',
                  style: AppTypography.h1.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Manage user accounts, lecturer registrations, course catalog, and class enrollments.',
                  style: AppTypography.bodySmall.copyWith(
                    color: const Color(0xFFE2A8B5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Admin System Stats
          Text(
            'System Statistics',
            style: AppTypography.h3.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Pending Lecturers',
                  value: '3',
                  note: 'Awaiting approval',
                  icon: Icons.hourglass_top_rounded,
                  colorBg: const Color(0xFF3B3020),
                  colorFg: const Color(0xFFE9B564),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Total Users',
                  value: '152',
                  note: '120 MHS, 30 DSN, 2 ADM',
                  icon: Icons.people_outline_rounded,
                  colorBg: AppColors.iconBoxBlueBg,
                  colorFg: AppColors.iconBoxBlueText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Courses Catalog',
                  value: '12',
                  note: 'Across 4 departments',
                  icon: Icons.auto_stories_outlined,
                  colorBg: AppColors.iconBoxPurpleBg,
                  colorFg: AppColors.iconBoxPurpleText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Active Classes',
                  value: '18',
                  note: '2026/2027 Odd',
                  icon: Icons.class_outlined,
                  colorBg: const Color(0xFF1B3835),
                  colorFg: const Color(0xFF68D1AC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Admin Administrative Tools
          Text(
            'Administrative Operations',
            style: AppTypography.h3.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          _buildAdminActionCard(
            context,
            icon: Icons.badge_outlined,
            title: 'Lecturer Approvals',
            subtitle: 'Review and approve/reject new lecturer registration requests.',
            badgeText: '3 Pending',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.adminLecturerApprovals);
            },
          ),
          const SizedBox(height: 10),
          _buildAdminActionCard(
            context,
            icon: Icons.manage_accounts_outlined,
            title: 'User Management & Identity Correction',
            subtitle: 'View users, correct official Name / NIM / NIP with audit log.',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.adminUserManagement);
            },
          ),
          const SizedBox(height: 10),
          _buildAdminActionCard(
            context,
            icon: Icons.auto_stories_outlined,
            title: 'Course Management',
            subtitle: 'Create, update, archive, or delete course entries.',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.adminCourseManagement);
            },
          ),
          const SizedBox(height: 10),
          _buildAdminActionCard(
            context,
            icon: Icons.how_to_reg_outlined,
            title: 'Class Enrollment & Lecturer Assignment',
            subtitle: 'Assign lecturers and enroll/remove students in active classes.',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.adminClassEnrollment);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required String note,
    required IconData icon,
    required Color colorBg,
    required Color colorFg,
  }) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 11),
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: colorBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 18, color: colorFg),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTypography.h1.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            note,
            style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    String? badgeText,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.iconBoxBlueBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 22, color: AppColors.iconBoxBlueText),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: AppTypography.label.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    if (badgeText != null) ...[
                      const SizedBox(width: 8),
                      AppBadge(label: badgeText, variant: AppBadgeVariant.orange),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.darkMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, size: 22, color: AppColors.darkMuted),
        ],
      ),
    );
  }
}
