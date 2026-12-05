import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_badge.dart';
import '../../app/routes.dart';

class TasksListScreen extends StatefulWidget {
  final String userRole;

  const TasksListScreen({
    super.key,
    this.userRole = 'Student',
  });

  @override
  State<TasksListScreen> createState() => _TasksListScreenState();
}

class _TasksListScreenState extends State<TasksListScreen> {
  String _selectedFilter = 'All';
  String _searchQuery = '';
  final _searchController = TextEditingController();

  final List<String> _filters = ['All', 'Pending', 'Due Soon', 'Submitted', 'Graded'];

  final List<Map<String, dynamic>> _tasks = [
    {
      'id': 'erd',
      'type': 'assignment',
      'course': 'Database Systems',
      'title': 'Entity Relationship Diagram (ERD)',
      'desc': 'Design a normalized ERD for a university library management system.',
      'due': 'Tomorrow, 23:59',
      'status': 'Due Soon',
      'badgeVariant': AppBadgeVariant.orange,
      'score': null,
    },
    {
      'id': 'quiz1',
      'type': 'assessment',
      'course': 'Database Systems',
      'title': 'Assessment 1: ERD & Relational Quiz',
      'desc': '25 multiple choice questions covering 1NF, 2NF, 3NF.',
      'due': 'Oct 14, 23:59',
      'status': 'Pending',
      'badgeVariant': AppBadgeVariant.blue,
      'score': null,
    },
    {
      'id': 'wireframe',
      'type': 'assignment',
      'course': 'UI/UX Design',
      'title': 'Mobile App Wireframe Submission',
      'desc': 'Low-fidelity wireframes for LMS mobile interface.',
      'due': 'Oct 10, 23:59',
      'status': 'Submitted',
      'badgeVariant': AppBadgeVariant.purple,
      'score': null,
    },
    {
      'id': 'html_portfolio',
      'type': 'assignment',
      'course': 'Web Development',
      'title': 'Personal Portfolio HTML & CSS',
      'desc': 'Responsive personal website project.',
      'due': 'Oct 05, 23:59',
      'status': 'Graded',
      'badgeVariant': AppBadgeVariant.green,
      'score': '92 / 100',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredTasks {
    return _tasks.where((task) {
      final matchesFilter = _selectedFilter == 'All' || task['status'] == _selectedFilter;
      final query = _searchQuery.toLowerCase().trim();
      final matchesQuery = query.isEmpty ||
          (task['title'] as String).toLowerCase().contains(query) ||
          (task['course'] as String).toLowerCase().contains(query);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredTasks;
    final bool isLecturer = widget.userRole == 'Lecturer' || widget.userRole == 'Admin';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tasks & Assessments',
                style: AppTypography.h1.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              if (isLecturer)
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Use Section content tools to create new Assignment or Quiz.'),
                        backgroundColor: AppColors.interactive,
                      ),
                    );
                  },
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text('Create Task', style: TextStyle(fontSize: 11)),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            isLecturer
                ? 'Review student submissions, grade assignments, and manage quizzes.'
                : 'Track upcoming deadlines, submit assignments, and take quizzes.',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.darkMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 20),

          // Search Field
          AppTextField(
            label: 'Search Tasks',
            hint: 'Search by task title or course name...',
            controller: _searchController,
            prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.darkSubtext),
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
          ),
          const SizedBox(height: 16),

          // Filter Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _filters.map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: AppColors.selectedBg,
                    backgroundColor: AppColors.darkInputBg,
                    side: BorderSide(
                      color: isSelected ? AppColors.selectedBorder : AppColors.darkBorder,
                    ),
                    labelStyle: AppTypography.caption.copyWith(
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? AppColors.selectedText : AppColors.darkMuted,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),

          // Task List
          if (filtered.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Column(
                  children: [
                    const Icon(Icons.assignment_turned_in_outlined, size: 48, color: AppColors.darkMuted),
                    const SizedBox(height: 12),
                    Text('No tasks found', style: AppTypography.h3),
                    const SizedBox(height: 4),
                    Text('Check back later for new assignments or quizzes.',
                        style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
                  ],
                ),
              ),
            ),
          ] else ...[
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final task = filtered[index];
                return _buildTaskCard(context, task);
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, Map<String, dynamic> task) {
    final String type = task['type'] as String;

    return AppCard(
      onTap: () {
        if (type == 'assessment') {
          Navigator.pushNamed(
            context,
            AppRoutes.assessmentDetail,
            arguments: {
              'assessmentId': task['id'],
              'userRole': widget.userRole,
            },
          );
        } else {
          Navigator.pushNamed(
            context,
            AppRoutes.assignmentDetail,
            arguments: {
              'assignmentId': task['id'],
              'userRole': widget.userRole,
            },
          );
        }
      },
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: type == 'assessment'
                      ? AppColors.iconBoxPurpleBg
                      : AppColors.iconBoxBlueBg,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  type == 'assessment' ? Icons.quiz_outlined : Icons.assignment_outlined,
                  size: 18,
                  color: type == 'assessment' ? AppColors.iconBoxPurpleText : AppColors.iconBoxBlueText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task['course'] as String,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkSubtext,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      task['title'] as String,
                      style: AppTypography.h3.copyWith(
                        fontSize: 14,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              AppBadge(
                label: task['status'] as String,
                variant: task['badgeVariant'] as AppBadgeVariant,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            task['desc'] as String,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.darkMuted,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.access_time_rounded, size: 14, color: AppColors.darkMuted),
              const SizedBox(width: 4),
              Text(
                'Due: ${task['due']}',
                style: AppTypography.caption.copyWith(
                  color: AppColors.darkMuted,
                  fontSize: 11,
                ),
              ),
              if (task['score'] != null) ...[
                const Spacer(),
                Text(
                  'Score: ${task['score']}',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
