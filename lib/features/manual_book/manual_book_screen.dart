import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class ManualBookScreen extends StatefulWidget {
  const ManualBookScreen({super.key});

  @override
  State<ManualBookScreen> createState() => _ManualBookScreenState();
}

class _ManualBookScreenState extends State<ManualBookScreen> {
  final List<Map<String, dynamic>> _topics = [
    {
      'title': '1. Account & Role System',
      'content': 'LeMaSin supports Student, Lecturer, and Admin roles. Log in using registered email credentials.',
      'isExpanded': true,
    },
    {
      'title': '2. Dashboard Overview',
      'content': 'View course stats, upcoming schedules, quick action shortcuts, and pending tasks in one place.',
      'isExpanded': false,
    },
    {
      'title': '3. Navigating Courses & Materials',
      'content': 'Filter active courses by day (ALL, Mon-Fri). Open course detail to view expandable section materials.',
      'isExpanded': false,
    },
    {
      'title': '4. Submitting Assignments',
      'content': 'Open an assignment item, enter text answer or attach up to 5 files (max 100MB per file), then click Submit.',
      'isExpanded': false,
    },
    {
      'title': '5. Taking Assessment Quizzes',
      'content': 'Read rules (25 questions, 30 mins, 1 attempt). Autosave tracks answers. Submit before timer ends.',
      'isExpanded': false,
    },
    {
      'title': '6. Class Attendance Check-in',
      'content': 'Check-in using Dynamic QR scan or Selfie + GPS verification during active class session time window.',
      'isExpanded': false,
    },
    {
      'title': '7. Viewing Grades & GPA',
      'content': 'Track cumulative GPA and breakdown for assignments, quizzes, and overall letter grade per course.',
      'isExpanded': false,
    },
    {
      'title': '8. Managing Profile & Preferences',
      'content': 'Toggle dark/light mode appearance, select system language, and inspect official read-only ID.',
      'isExpanded': false,
    },
    {
      'title': '9. Lecturer Course Management',
      'content': 'Lecturers can add sections, publish PDF/video materials, review student submissions, and grade work.',
      'isExpanded': false,
    },
    {
      'title': '10. Lecturer Attendance Sessions',
      'content': 'Open attendance session, display fullscreen dynamic QR, verify selfie submissions, or mark manual attendance.',
      'isExpanded': false,
    },
    {
      'title': '11. Admin Administration Tools',
      'content': 'Approve/reject lecturer applications, correct user identity records with audit logs, and manage enrollments.',
      'isExpanded': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Manual Book & FAQ'),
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
              Text(
                'User Manual & Guidelines',
                style: AppTypography.h1.copyWith(fontSize: 22, color: Colors.white),
              ),
              const SizedBox(height: 6),
              Text(
                'Accordion guides for using LeMaSin features.',
                style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted),
              ),
              const SizedBox(height: 20),

              ..._topics.map((item) {
                final bool isExp = item['isExpanded'] as bool;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColors.darkCard,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.darkBorder),
                  ),
                  child: ExpansionTile(
                    shape: const Border(),
                    initiallyExpanded: isExp,
                    title: Text(
                      item['title'] as String,
                      style: AppTypography.h3.copyWith(fontSize: 14, color: Colors.white),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Text(
                          item['content'] as String,
                          style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, height: 1.5),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
