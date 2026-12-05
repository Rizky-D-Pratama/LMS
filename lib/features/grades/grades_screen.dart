import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';

class GradesScreen extends StatelessWidget {
  final String userRole;

  const GradesScreen({
    super.key,
    this.userRole = 'Student',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Grade Summary'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // GPA Summary Card
              AppCard(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.iconBoxPurpleBg,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.grade_outlined, size: 32, color: AppColors.iconBoxPurpleText),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Cumulative GPA', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
                          const SizedBox(height: 2),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text('3.75', style: AppTypography.brandTitle.copyWith(fontSize: 32, color: Colors.white)),
                              const SizedBox(width: 6),
                              Text('/ 4.00', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const AppBadge(label: 'Grade A', variant: AppBadgeVariant.green),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Text('Course Grades Breakdown', style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white)),
              const SizedBox(height: 12),

              _buildGradeCourseCard(
                context,
                code: 'DBS101',
                name: 'Database Systems',
                grade: 'A',
                score: '88.5 / 100',
                assignmentScore: '90.0',
                quizScore: '87.0',
              ),
              const SizedBox(height: 12),
              _buildGradeCourseCard(
                context,
                code: 'UXD202',
                name: 'UI/UX Design',
                grade: 'A-',
                score: '84.0 / 100',
                assignmentScore: '85.0',
                quizScore: '83.0',
              ),
              const SizedBox(height: 12),
              _buildGradeCourseCard(
                context,
                code: 'WEB201',
                name: 'Web Development',
                grade: 'A',
                score: '92.0 / 100',
                assignmentScore: '94.0',
                quizScore: '90.0',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradeCourseCard(
    BuildContext context, {
    required String code,
    required String name,
    required String grade,
    required String score,
    required String assignmentScore,
    required String quizScore,
  }) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(code, style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontWeight: FontWeight.bold)),
              const Spacer(),
              Text(
                'Grade: $grade',
                style: AppTypography.h3.copyWith(color: AppColors.selectedText, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(name, style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 12),
          const Divider(color: AppColors.darkBorder),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Assignment Score: $assignmentScore', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
              Text('Quiz Score: $quizScore', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
            ],
          ),
        ],
      ),
    );
  }
}
