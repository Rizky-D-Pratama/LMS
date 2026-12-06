import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/services/auth_service.dart';
import '../../app/routes.dart';

class StudentDashboardScreen extends StatelessWidget {
  final String userEmail;
  final VoidCallback? onGoToCourses;
  final VoidCallback? onGoToTasks;

  const StudentDashboardScreen({
    super.key,
    this.userEmail = 'student@domain.ac.id',
    this.onGoToCourses,
    this.onGoToTasks,
  });

  @override
  Widget build(BuildContext context) {
    final currentUser = AuthService.instance.currentUser;
    final metaName = currentUser?.userMetadata?['full_name'] as String?;
    
    String displayName = 'Mahasiswa';
    if (metaName != null && metaName.trim().isNotEmpty) {
      displayName = metaName.split(' ')[0];
    } else if (userEmail.isNotEmpty && userEmail.contains('@')) {
      final namePart = userEmail.split('@')[0];
      if (namePart.contains('.')) {
        final parts = namePart.split('.');
        if (parts[0].isNotEmpty) {
          displayName = parts[0][0].toUpperCase() + parts[0].substring(1);
        }
      } else if (namePart.isNotEmpty) {
        displayName = namePart[0].toUpperCase() + namePart.substring(1);
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Teks bagian paling atas (Page Heading tanpa tanggal)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LET’S MAKE TODAY COUNT',
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.primary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Your learning dashboard',
                style: AppTypography.h1.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).colorScheme.onSurface,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Ready to continue learning? You’ve got this.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.darkSubtext,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // 2. Greeting Card (Welcome Card Hero Banner)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF151C2C), Color(0xFF1A2942)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF2C3C5C), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, $displayName! 👋',
                  style: AppTypography.h1.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Ready to continue learning?',
                  style: AppTypography.bodySmall.copyWith(
                    color: const Color(0xFFA8B8D0),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: onGoToCourses,
                  label: const Text('Continue learning'),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // 3. Statistics (Academic Overview - exactly 3 cards in 1 row, without header title)
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Enrolled courses',
                  value: '4',
                  note: 'This semester',
                  icon: Icons.book_outlined,
                  colorBg: AppColors.iconBoxBlueBg,
                  colorFg: AppColors.iconBoxBlueText,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Tasks to complete',
                  value: '3',
                  note: '2 due this week',
                  icon: Icons.assignment_outlined,
                  colorBg: AppColors.iconBoxPurpleBg,
                  colorFg: AppColors.iconBoxPurpleText,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStatCard(
                  context,
                  title: 'Learning progress',
                  value: '60%',
                  note: '+12% from last week',
                  icon: Icons.bar_chart_rounded,
                  colorBg: const Color(0xFF1B3835),
                  colorFg: const Color(0xFF68D1AC),
                  isSuccessNote: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // 4. Quick Actions (4 student actions matching Figma Make)
          Text(
            'Quick Actions',
            style: AppTypography.h3.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.8,
            children: [
              _buildQuickActionCard(
                context,
                icon: Icons.article_outlined,
                label: 'Pre-Test',
                colorBg: AppColors.iconBoxBlueBg,
                colorFg: AppColors.iconBoxBlueText,
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.assessmentDetail, arguments: {'assessmentId': 'pre'});
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.check_circle_outline,
                label: 'Presence',
                colorBg: AppColors.iconBoxPurpleBg,
                colorFg: AppColors.iconBoxPurpleText,
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.attendance);
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.bar_chart_rounded,
                label: 'Your Grade',
                colorBg: const Color(0xFF1B3835),
                colorFg: const Color(0xFF68D1AC),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.grades);
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.assignment_outlined,
                label: 'Post-Test',
                colorBg: const Color(0xFF3B3020),
                colorFg: const Color(0xFFE9B564),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.assessmentDetail, arguments: {'assessmentId': 'post'});
                },
              ),
            ],
          ),
          const SizedBox(height: 28),

          // 5. Today's Schedule (No progress bar, no course icon, room icon with students count next to it)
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
                child: Text('View all courses', style: AppTypography.caption.copyWith(color: AppColors.darkLink)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildScheduleCard(
            context,
            startTime: '08:00',
            endTime: '09:40',
            dividerColor: AppColors.primary,
            courseName: 'Database Systems',
            lecturer: 'Dr. Sinta Dewi',
            room: 'Room B204',
            studentsCount: '8 students',
            statusLabel: 'Up next',
            statusVariant: AppBadgeVariant.blue,
            onTap: onGoToCourses,
          ),
          const SizedBox(height: 12),
          _buildScheduleCard(
            context,
            startTime: '10:00',
            endTime: '11:40',
            dividerColor: AppColors.iconBoxPurpleText,
            courseName: 'UI/UX Design',
            lecturer: 'Ms. Nadia Putri',
            room: 'Design Lab',
            studentsCount: '8 students',
            statusLabel: 'Today',
            statusVariant: AppBadgeVariant.neutral,
            onTap: onGoToCourses,
          ),
          const SizedBox(height: 28),

          // 6. Upcoming Tasks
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
                child: Text('View all tasks', style: AppTypography.caption.copyWith(color: AppColors.darkLink)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildTaskItem(
            context,
            courseLabel: 'Database Systems',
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
            courseLabel: 'UI/UX Design',
            title: 'Mobile App Wireframe',
            dueText: 'Oct 12, 23:59',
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
    bool isSuccessNote = false,
  }) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: colorBg,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, size: 15, color: colorFg),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTypography.caption.copyWith(
              color: AppColors.darkMuted,
              fontSize: 9.5,
              height: 1.1,
            ),
            maxLines: 2,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTypography.h1.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            note,
            style: AppTypography.caption.copyWith(
              color: isSuccessNote ? const Color(0xFF68D1AC) : AppColors.darkSubtext,
              fontSize: 8.5,
              fontWeight: isSuccessNote ? FontWeight.w600 : FontWeight.normal,
              height: 1.1,
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color colorBg,
    required Color colorFg,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: colorBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: colorFg),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: AppTypography.label.copyWith(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.darkMuted),
        ],
      ),
    );
  }

  Widget _buildScheduleCard(
    BuildContext context, {
    required String startTime,
    required String endTime,
    required Color dividerColor,
    required String courseName,
    required String lecturer,
    required String room,
    required String studentsCount,
    required String statusLabel,
    required AppBadgeVariant statusVariant,
    required VoidCallback? onTap,
  }) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Time box
          SizedBox(
            width: 45,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  startTime,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  endTime,
                  style: AppTypography.caption.copyWith(
                    fontSize: 10,
                    color: AppColors.darkMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Divider bar
          Container(
            width: 3,
            height: 40,
            decoration: BoxDecoration(
              color: dividerColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          // Course Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  courseName,
                  style: AppTypography.h3.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  lecturer,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.darkMuted,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.meeting_room_outlined, size: 11, color: AppColors.darkMuted),
                    const SizedBox(width: 3),
                    Text(
                      room,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkMuted,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.people_outline, size: 11, color: AppColors.darkMuted),
                    const SizedBox(width: 3),
                    Text(
                      studentsCount,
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
          const SizedBox(width: 8),
          // Status and chevron
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppBadge(label: statusLabel, variant: statusVariant),
              const SizedBox(height: 10),
              const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.darkMuted),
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: AppTypography.label.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
