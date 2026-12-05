import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../app/routes.dart';

class AssessmentResultScreen extends StatelessWidget {
  final double score;
  final int correctCount;
  final int totalQuestions;
  final int timeSpent;

  const AssessmentResultScreen({
    super.key,
    this.score = 88.0,
    this.correctCount = 22,
    this.totalQuestions = 25,
    this.timeSpent = 1240, // in seconds
  });

  String _formatTimeSpent(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '$mins mins $secs secs';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Assessment Result'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),

              // Score Big Badge
              Center(
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: AppColors.darkCard,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.active, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.active.withValues(alpha: 0.3),
                        blurRadius: 30,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        score.toStringAsFixed(0),
                        style: AppTypography.brandTitle.copyWith(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          color: AppColors.selectedText,
                        ),
                      ),
                      Text(
                        'Out of 100',
                        style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              Text(
                'Assessment Completed!',
                textAlign: TextAlign.center,
                style: AppTypography.h1.copyWith(fontSize: 22, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Your attempt has been finalized and recorded automatically.',
                textAlign: TextAlign.center,
                style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted),
              ),
              const SizedBox(height: 28),

              // Summary Card
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildResultRow('Correct Answers', '$correctCount / $totalQuestions Questions', Icons.check_circle_outline, AppColors.success),
                    const Divider(height: 24, color: AppColors.darkBorder),
                    _buildResultRow('Time Spent', _formatTimeSpent(timeSpent), Icons.timer_outlined, AppColors.selectedText),
                    const Divider(height: 24, color: AppColors.darkBorder),
                    _buildResultRow('Final Score', '${score.toStringAsFixed(1)} / 100', Icons.grade_outlined, AppColors.warning),
                  ],
                ),
              ),

              const Spacer(),

              AppButton(
                text: 'Return to Dashboard',
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultRow(String title, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Text(title, style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted)),
        const Spacer(),
        Text(value, style: AppTypography.label.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
