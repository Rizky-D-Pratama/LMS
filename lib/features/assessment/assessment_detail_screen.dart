import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_badge.dart';
import '../../app/routes.dart';

class AssessmentDetailScreen extends StatelessWidget {
  final String assessmentId;
  final String userRole;

  const AssessmentDetailScreen({
    super.key,
    this.assessmentId = 'quiz1',
    this.userRole = 'Student',
  });

  void _showStartConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Start Assessment?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
          'You are about to start Assessment 1: ERD & Relational Quiz.\n\n• Time limit: 30 Minutes\n• Total questions: 25 Multiple Choice\n• Attempt limit: 1 attempt\n\nOnce started, the timer will begin and cannot be paused.',
          style: TextStyle(color: AppColors.darkMuted, fontSize: 13, height: 1.5),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.darkBorder),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel', style: TextStyle(color: AppColors.darkMuted)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.pushNamed(
                      context,
                      AppRoutes.assessmentPlayer,
                      arguments: {'assessmentId': assessmentId},
                    );
                  },
                  child: const Text('Start Quiz'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLecturer = userRole == 'Lecturer' || userRole == 'Admin';

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Assessment Detail'),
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
              // Header Card
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const AppBadge(label: 'Database Systems', variant: AppBadgeVariant.purple),
                        const Spacer(),
                        const AppBadge(label: 'Max Score: 100', variant: AppBadgeVariant.neutral),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Assessment 1: ERD & Relational Quiz',
                      style: AppTypography.h1.copyWith(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '25 Multiple Choice Questions · 1NF, 2NF, 3NF Normalization & Relational Algebra.',
                      style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Assessment Rules / Parameters Card
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Quiz Rules & Conditions', style: AppTypography.h3.copyWith(color: Colors.white)),
                    const SizedBox(height: 14),
                    const _FactRow(icon: Icons.format_list_numbered, title: 'Number of Questions', value: '25 Questions'),
                    const Divider(height: 20, color: AppColors.darkBorder),
                    const _FactRow(icon: Icons.timer_outlined, title: 'Time Limit', value: '30 Minutes'),
                    const Divider(height: 20, color: AppColors.darkBorder),
                    const _FactRow(icon: Icons.replay_outlined, title: 'Attempt Limit', value: '1 Attempt Allowed'),
                    const Divider(height: 20, color: AppColors.darkBorder),
                    const _FactRow(icon: Icons.save_outlined, title: 'Autosave', value: 'Active (Answers auto-saved)'),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              if (isLecturer) ...[
                AppButton(
                  text: 'Edit Quiz Questions & Keys',
                  variant: AppButtonVariant.outline,
                  icon: Icons.edit_note_rounded,
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.assessmentEditor);
                  },
                ),
              ] else ...[
                AppButton(
                  text: 'Start Assessment Now',
                  trailingIcon: Icons.play_arrow_rounded,
                  onPressed: () => _showStartConfirmation(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _FactRow({required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.iconBoxBlueText),
        const SizedBox(width: 12),
        Text(title, style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted)),
        const Spacer(),
        Text(value, style: AppTypography.label.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
