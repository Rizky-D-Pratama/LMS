import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';
import '../../app/routes.dart';

class LecturerDashboardScreen extends StatelessWidget {
  final VoidCallback? onGoToCourses;
  final VoidCallback? onGoToTasks;

  const LecturerDashboardScreen({
    super.key,
    this.onGoToCourses,
    this.onGoToTasks,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Lecturer Welcome Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E2838), Color(0xFF1D4ED8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF283E61), width: 1),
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
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'LECTURER PORTAL',
                      style: AppTypography.eyebrow.copyWith(color: const Color(0xFF8AB6FB)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Welcome, Dr. Sinta Dewi! 👋',
                  style: AppTypography.h1.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You have 8 pending student submissions to grade for Database Systems.',
                  style: AppTypography.bodySmall.copyWith(
                    color: const Color(0xFFA8B8D0),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: onGoToCourses,
                  icon: const Icon(Icons.manage_search_rounded, size: 18),
                  label: const Text('Manage Assigned Courses'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Teaching Stats
          Text(
            'Teaching Overview',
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
                  title: 'Assigned Courses',
                  value: '3',
                  note: 'DBS101, MAT102, WEB201',
                  icon: Icons.auto_stories_outlined,
                  colorBg: AppColors.iconBoxBlueBg,
                  colorFg: AppColors.iconBoxBlueText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'To Grade',
                  value: '8',
                  note: 'Submissions pending',
                  icon: Icons.rate_review_outlined,
                  colorBg: const Color(0xFF3B3020),
                  colorFg: const Color(0xFFE9B564),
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
                  title: 'Active Session',
                  value: '1 QR',
                  note: 'DBS101 Check-in open',
                  icon: Icons.qr_code_2_rounded,
                  colorBg: const Color(0xFF1B3835),
                  colorFg: const Color(0xFF68D1AC),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Total Students',
                  value: '84',
                  note: 'Across 3 classes',
                  icon: Icons.people_outline_rounded,
                  colorBg: AppColors.iconBoxPurpleBg,
                  colorFg: AppColors.iconBoxPurpleText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Lecturer Quick Actions
          Text(
            'Lecturer Actions',
            style: AppTypography.h3.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildQuickActionCard(
                  context,
                  icon: Icons.qr_code_2_rounded,
                  label: 'Attendance Session',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.attendance);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildQuickActionCard(
                  context,
                  icon: Icons.assignment_turned_in_outlined,
                  label: 'Grade Submissions',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.tasks);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Today's Teaching Schedule
          Text(
            "Today's Classes",
            style: AppTypography.h3.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.darkInputBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '08:00 - 09:40',
                        style: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.selectedText,
                        ),
                      ),
                    ),
                    const AppBadge(label: 'Active Now', variant: AppBadgeVariant.green),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Database Systems (DBS101)',
                  style: AppTypography.h3.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  'Room B204 · 32 Students Enrolled',
                  style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 11),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          side: const BorderSide(color: AppColors.darkBorder),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.attendance);
                        },
                        icon: const Icon(Icons.qr_code_rounded, size: 16),
                        label: const Text('Open QR', style: TextStyle(fontSize: 11)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.interactive,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        ),
                        onPressed: onGoToCourses,
                        child: const Text('View Class', style: TextStyle(fontSize: 11)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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

  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.iconBoxBlueBg,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 20, color: AppColors.iconBoxBlueText),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTypography.label.copyWith(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          const Icon(Icons.chevron_right_rounded, size: 20, color: AppColors.darkMuted),
        ],
      ),
    );
  }
}
