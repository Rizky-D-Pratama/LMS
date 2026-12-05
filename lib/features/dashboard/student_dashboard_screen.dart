import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';
import '../../app/routes.dart';

class StudentDashboardScreen extends StatelessWidget {
  final VoidCallback? onGoToCourses;
  final VoidCallback? onGoToTasks;

  const StudentDashboardScreen({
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
          // Welcome Card Hero Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF172641), Color(0xFF1E3A8A)],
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
                        color: Color(0xFF70AAFF),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'STUDENT WORKSPACE',
                      style: AppTypography.eyebrow.copyWith(color: const Color(0xFF8AB6FB)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Keep pushing your learning goals today! 🚀',
                  style: AppTypography.h1.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You have 2 classes scheduled for today and 1 assignment due soon.',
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
                  icon: const Icon(Icons.play_arrow_rounded, size: 18),
                  label: const Text('Continue Learning'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Stats Grid
          Text(
            'Academic Overview',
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
                  title: 'GPA',
                  value: '3.75',
                  note: 'Out of 4.00',
                  icon: Icons.auto_awesome,
                  colorBg: AppColors.iconBoxPurpleBg,
                  colorFg: AppColors.iconBoxPurpleText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Enrolled Courses',
                  value: '4',
                  note: 'Active semester',
                  icon: Icons.book_outlined,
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
                  title: 'Tasks Done',
                  value: '12 / 15',
                  note: '80% completion',
                  icon: Icons.check_circle_outline,
                  colorBg: const Color(0xFF1B3835),
                  colorFg: const Color(0xFF68D1AC),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Attendance',
                  value: '95%',
                  note: '19/20 Sessions',
                  icon: Icons.qr_code_scanner_rounded,
                  colorBg: const Color(0xFF3C3023),
                  colorFg: const Color(0xFFECB46D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Quick Actions
          Text(
            'Quick Actions',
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
                  icon: Icons.qr_code_scanner_rounded,
                  label: 'Check-in Attendance',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.attendance);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildQuickActionCard(
                  context,
                  icon: Icons.grade_outlined,
                  label: 'View Grades',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.grades);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Today's Schedule
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Schedule",
                style: AppTypography.h3.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              TextButton(
                onPressed: onGoToCourses,
                child: Text('All Courses', style: AppTypography.caption.copyWith(color: AppColors.darkLink)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildScheduleCard(
            context,
            time: '08:00 - 09:40',
            courseName: 'Database Systems',
            code: 'DBS101',
            lecturer: 'Dr. Sinta Dewi',
            room: 'Room B204',
            progress: 0.65,
          ),
          const SizedBox(height: 12),
          _buildScheduleCard(
            context,
            time: '10:00 - 11:40',
            courseName: 'UI/UX Design',
            code: 'UXD202',
            lecturer: 'Ms. Nadia Putri',
            room: 'Design Lab',
            progress: 0.48,
          ),
          const SizedBox(height: 28),

          // Upcoming Tasks
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming Tasks',
                style: AppTypography.h3.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              TextButton(
                onPressed: onGoToTasks,
                child: Text('View All', style: AppTypography.caption.copyWith(color: AppColors.darkLink)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildTaskItem(
            context,
            courseLabel: 'Database Systems · Assignment',
            title: 'Entity Relationship Diagram',
            dueText: 'Tomorrow, 23:59',
            badgeLabel: 'Due Soon',
            badgeVariant: AppBadgeVariant.orange,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.tasks);
            },
          ),
          const SizedBox(height: 10),
          _buildTaskItem(
            context,
            courseLabel: 'UI/UX Design · Quiz',
            title: 'Mobile App Usability Quiz',
            dueText: 'Oct 14, 23:59',
            badgeLabel: 'Pending',
            badgeVariant: AppBadgeVariant.blue,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.tasks);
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
                  style: AppTypography.caption.copyWith(
                    color: AppColors.darkMuted,
                    fontSize: 11,
                  ),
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
            style: AppTypography.caption.copyWith(
              color: AppColors.darkSubtext,
              fontSize: 10,
            ),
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

  Widget _buildScheduleCard(
    BuildContext context, {
    required String time,
    required String courseName,
    required String code,
    required String lecturer,
    required String room,
    required double progress,
  }) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.darkInputBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  time,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.selectedText,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                code,
                style: AppTypography.caption.copyWith(
                  color: AppColors.darkMuted,
                  fontSize: 11,
                ),
              ),
              const Spacer(),
              const Icon(Icons.room_outlined, size: 14, color: AppColors.darkMuted),
              const SizedBox(width: 4),
              Text(
                room,
                style: AppTypography.caption.copyWith(
                  color: AppColors.darkMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            courseName,
            style: AppTypography.h3.copyWith(
              fontSize: 15,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            lecturer,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.darkMuted,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    backgroundColor: AppColors.darkInputBg,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.active),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${(progress * 100).toInt()}%',
                style: AppTypography.caption.copyWith(
                  color: AppColors.darkSubtext,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(
    BuildContext context, {
    required String courseLabel,
    required String title,
    required String dueText,
    required String badgeLabel,
    required AppBadgeVariant badgeVariant,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  courseLabel,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.darkSubtext,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: AppTypography.label.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 12, color: AppColors.darkMuted),
                    const SizedBox(width: 4),
                    Text(
                      dueText,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkMuted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppBadge(label: badgeLabel, variant: badgeVariant),
        ],
      ),
    );
  }
}
