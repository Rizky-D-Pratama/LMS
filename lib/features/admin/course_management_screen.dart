import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_badge.dart';

class CourseManagementScreen extends StatefulWidget {
  const CourseManagementScreen({super.key});

  @override
  State<CourseManagementScreen> createState() => _CourseManagementScreenState();
}

class _CourseManagementScreenState extends State<CourseManagementScreen> {
  final List<Map<String, dynamic>> _courses = [
    {'code': 'DBS101', 'name': 'Database Systems', 'status': 'Active', 'hasClass': true},
    {'code': 'UXD202', 'name': 'UI/UX Design', 'status': 'Active', 'hasClass': true},
    {'code': 'WEB201', 'name': 'Web Development', 'status': 'Active', 'hasClass': true},
    {'code': 'ALG001', 'name': 'Algorithms Archive', 'status': 'Archived', 'hasClass': false},
  ];

  void _showAddCourseDialog() {
    final codeCtrl = TextEditingController();
    final nameCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add New Course Entry', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(label: 'Course Code (Unique Uppercase)', hint: 'e.g., MBL301', controller: codeCtrl),
            const SizedBox(height: 12),
            AppTextField(label: 'Course Name', hint: 'e.g., Mobile Application Dev', controller: nameCtrl),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel', style: TextStyle(color: AppColors.darkMuted))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              if (codeCtrl.text.trim().isNotEmpty && nameCtrl.text.trim().isNotEmpty) {
                setState(() {
                  _courses.add({'code': codeCtrl.text.trim().toUpperCase(), 'name': nameCtrl.text.trim(), 'status': 'Active', 'hasClass': false});
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Course created!'), backgroundColor: AppColors.success));
              }
            },
            child: const Text('Create Course'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Course Management'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded, color: Colors.white), onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(icon: const Icon(Icons.add_rounded, color: Colors.white), onPressed: _showAddCourseDialog),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: _courses.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, idx) {
            final c = _courses[idx];
            final bool isArchived = c['status'] == 'Archived';
            final bool hasClass = c['hasClass'] as bool;

            return AppCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(c['code'] as String, style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            AppBadge(
                              label: c['status'] as String,
                              variant: isArchived ? AppBadgeVariant.neutral : AppBadgeVariant.green,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(c['name'] as String, style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 15)),
                      ],
                    ),
                  ),
                  if (!hasClass && !isArchived)
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
                      tooltip: 'Delete course without classes',
                      onPressed: () {
                        setState(() => _courses.removeAt(idx));
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Course deleted!')));
                      },
                    )
                  else
                    IconButton(
                      icon: Icon(isArchived ? Icons.unarchive_outlined : Icons.archive_outlined, color: AppColors.darkMuted),
                      tooltip: isArchived ? 'Unarchive' : 'Archive course',
                      onPressed: () {
                        setState(() {
                          c['status'] = isArchived ? 'Active' : 'Archived';
                        });
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
