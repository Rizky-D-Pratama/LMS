import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_badge.dart';
import '../../app/routes.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;
  final String courseName;
  final String courseCode;
  final String lecturer;
  final String time;
  final String day;
  final String room;
  final String userRole;

  const CourseDetailScreen({
    super.key,
    this.courseId = 'database',
    this.courseName = 'Database Systems',
    this.courseCode = 'DBS101',
    this.lecturer = 'Dr. Sinta Dewi',
    this.time = '08:00 - 09:40',
    this.day = 'Monday',
    this.room = 'Room B204',
    this.userRole = 'Student',
  });

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  late List<Map<String, dynamic>> _sections;

  @override
  void initState() {
    super.initState();
    _sections = [
      {
        'id': 'sec_general',
        'title': 'General',
        'description': 'General announcements, course syllabus, and lecture guidelines.',
        'isExpanded': true,
        'items': [
          {
            'type': 'file',
            'title': 'Course Syllabus 2026.pdf',
            'subtitle': 'PDF Document · 1.2 MB',
            'icon': Icons.picture_as_pdf_outlined,
          },
          {
            'type': 'video',
            'title': 'Lecture Overview & Expectations',
            'subtitle': 'YouTube Video · 15 mins',
            'icon': Icons.play_circle_outline_rounded,
          },
        ],
      },
      {
        'id': 'sec_mod1',
        'title': 'Module 1: Relational Model & ERD',
        'description': 'Concepts of relational databases, entities, attributes, and relationships.',
        'isExpanded': true,
        'items': [
          {
            'type': 'file',
            'title': 'Lecture 01 - ERD Fundamentals.pptx',
            'subtitle': 'PowerPoint Presentation · 4.5 MB',
            'icon': Icons.slideshow_outlined,
          },
          {
            'type': 'assignment',
            'title': 'Assignment 1: University ERD Diagram',
            'subtitle': 'Due Tomorrow, 23:59 · 100 Points',
            'icon': Icons.assignment_outlined,
            'assignmentId': 'erd',
          },
          {
            'type': 'assessment',
            'title': 'Assessment 1: ERD & Relational Quiz',
            'subtitle': '25 Questions · 30 Mins',
            'icon': Icons.quiz_outlined,
            'assessmentId': 'quiz1',
          },
        ],
      },
      {
        'id': 'sec_mod2',
        'title': 'Module 2: SQL & Normalization',
        'description': '1NF, 2NF, 3NF normalization rules and DDL/DML SQL query execution.',
        'isExpanded': false,
        'items': [
          {
            'type': 'file',
            'title': 'Lecture 02 - Normalization Rules.pdf',
            'subtitle': 'PDF Document · 2.1 MB',
            'icon': Icons.picture_as_pdf_outlined,
          },
          {
            'type': 'video',
            'title': 'Live Demo: SQL JOIN Queries',
            'subtitle': 'YouTube Video · 28 mins',
            'icon': Icons.play_circle_outline_rounded,
          },
        ],
      },
    ];
  }

  void _showAddSectionDialog() {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add New Section', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              label: 'Section Title',
              hint: 'e.g., Module 3: Indexing & Transactions',
              controller: titleController,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: 'Description (Optional)',
              hint: 'Overview of learning outcomes for this section',
              controller: descController,
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: AppColors.darkMuted)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              if (titleController.text.trim().isNotEmpty) {
                setState(() {
                  _sections.add({
                    'id': 'sec_${DateTime.now().millisecondsSinceEpoch}',
                    'title': titleController.text.trim(),
                    'description': descController.text.trim(),
                    'isExpanded': true,
                    'items': [],
                  });
                });
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add Section'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool canManage = widget.userRole == 'Lecturer' || widget.userRole == 'Admin';

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: Text(widget.courseCode),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (canManage)
            IconButton(
              icon: const Icon(Icons.add_rounded, color: Colors.white),
              tooltip: 'Add Section',
              onPressed: _showAddSectionDialog,
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Course Header Card
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppBadge(label: widget.courseCode, variant: AppBadgeVariant.blue),
                        const Spacer(),
                        const Icon(Icons.schedule, size: 14, color: AppColors.darkMuted),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.day} · ${widget.time}',
                          style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.courseName,
                      style: AppTypography.h1.copyWith(fontSize: 22, color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.person_outline, size: 14, color: AppColors.darkMuted),
                        const SizedBox(width: 4),
                        Text(
                          'Lecturer: ${widget.lecturer}',
                          style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 11),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.room_outlined, size: 14, color: AppColors.darkMuted),
                        const SizedBox(width: 4),
                        Text(
                          widget.room,
                          style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Course Roster & Sections Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Course Sections',
                    style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white),
                  ),
                  if (canManage)
                    TextButton.icon(
                      onPressed: _showAddSectionDialog,
                      icon: const Icon(Icons.add_circle_outline_rounded, size: 16),
                      label: const Text('Add Section', style: TextStyle(fontSize: 11)),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Sections Accordion List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _sections.length,
                itemBuilder: (context, idx) {
                  final sec = _sections[idx];
                  return _buildSectionCard(context, sec, idx);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, Map<String, dynamic> sec, int index) {
    final bool isExpanded = sec['isExpanded'] as bool;
    final List items = sec['items'] as List;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBorder, width: 1),
      ),
      child: Column(
        children: [
          // Section Header Toggle
          InkWell(
            onTap: () {
              setState(() {
                sec['isExpanded'] = !isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.darkInputBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.selectedText,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sec['title'] as String,
                          style: AppTypography.h3.copyWith(fontSize: 14, color: Colors.white),
                        ),
                        if ((sec['description'] as String).isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            sec['description'] as String,
                            style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 10),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.darkMuted,
                  ),
                ],
              ),
            ),
          ),

          // Section Items Content
          if (isExpanded) ...[
            const Divider(height: 1, color: AppColors.darkBorder),
            if (items.isEmpty) ...[
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'No materials or activities added to this section yet.',
                  style: AppTypography.caption.copyWith(color: AppColors.darkMuted),
                ),
              ),
            ] else ...[
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (context, index) => const Divider(height: 1, color: AppColors.darkBorder),
                itemBuilder: (context, iIdx) {
                  final item = items[iIdx] as Map<String, dynamic>;
                  return _buildSectionItemTile(context, item);
                },
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildSectionItemTile(BuildContext context, Map<String, dynamic> item) {
    final String type = item['type'] as String;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: type == 'assignment'
              ? const Color(0xFF3B3020)
              : type == 'assessment'
                  ? AppColors.iconBoxPurpleBg
                  : AppColors.iconBoxBlueBg,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(
          item['icon'] as IconData,
          size: 18,
          color: type == 'assignment'
              ? const Color(0xFFE9B564)
              : type == 'assessment'
                  ? AppColors.iconBoxPurpleText
                  : AppColors.iconBoxBlueText,
        ),
      ),
      title: Text(
        item['title'] as String,
        style: AppTypography.label.copyWith(fontSize: 12, color: Colors.white),
      ),
      subtitle: Text(
        item['subtitle'] as String,
        style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 10),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.darkMuted),
      onTap: () {
        if (type == 'assignment') {
          Navigator.pushNamed(
            context,
            AppRoutes.assignmentDetail,
            arguments: {
              'assignmentId': item['assignmentId'] ?? 'erd',
              'userRole': widget.userRole,
            },
          );
        } else if (type == 'assessment') {
          Navigator.pushNamed(
            context,
            AppRoutes.assessmentDetail,
            arguments: {
              'assessmentId': item['assessmentId'] ?? 'quiz1',
              'userRole': widget.userRole,
            },
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opening material: ${item['title']}'),
              backgroundColor: AppColors.active,
            ),
          );
        }
      },
    );
  }
}
