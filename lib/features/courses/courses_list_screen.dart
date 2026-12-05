import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../../app/routes.dart';

class CoursesListScreen extends StatefulWidget {
  final String userRole;

  const CoursesListScreen({
    super.key,
    this.userRole = 'Student',
  });

  @override
  State<CoursesListScreen> createState() => _CoursesListScreenState();
}

class _CoursesListScreenState extends State<CoursesListScreen> {
  String _selectedDay = 'ALL';
  String _searchQuery = '';
  final _searchController = TextEditingController();

  final List<String> _dayFilters = [
    'ALL',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
  ];

  final List<Map<String, dynamic>> _allCourses = [
    {
      'id': 'database',
      'code': 'DBS101',
      'name': 'Database Systems',
      'lecturer': 'Dr. Sinta Dewi',
      'time': '08:00 - 09:40',
      'day': 'Monday',
      'room': 'Room B204',
      'studentsCount': 32,
      'progress': 0.65,
      'symbol': '▤',
      'color': AppColors.iconBoxBlueBg,
      'textColor': AppColors.iconBoxBlueText,
    },
    {
      'id': 'design',
      'code': 'UXD202',
      'name': 'UI/UX Design',
      'lecturer': 'Ms. Nadia Putri',
      'time': '10:00 - 11:40',
      'day': 'Monday',
      'room': 'Design Lab',
      'studentsCount': 28,
      'progress': 0.48,
      'symbol': '◈',
      'color': AppColors.iconBoxPurpleBg,
      'textColor': AppColors.iconBoxPurpleText,
    },
    {
      'id': 'web',
      'code': 'WEB201',
      'name': 'Web Development',
      'lecturer': 'Mr. Aditya Wijaya',
      'time': '13:00 - 14:40',
      'day': 'Wednesday',
      'room': 'Online · Google Meet',
      'studentsCount': 35,
      'progress': 0.72,
      'symbol': '</>',
      'color': const Color(0xFF1B3835),
      'textColor': const Color(0xFF68D1AC),
    },
    {
      'id': 'math',
      'code': 'MAT102',
      'name': 'Discrete Mathematics',
      'lecturer': 'Dr. Sinta Dewi',
      'time': '09:00 - 10:40',
      'day': 'Thursday',
      'room': 'Room A102',
      'studentsCount': 30,
      'progress': 0.56,
      'symbol': '∑',
      'color': const Color(0xFF3C3023),
      'textColor': const Color(0xFFECB46D),
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredCourses {
    return _allCourses.where((course) {
      final matchesDay = _selectedDay == 'ALL' || course['day'] == _selectedDay;
      final query = _searchQuery.toLowerCase().trim();
      final matchesQuery = query.isEmpty ||
          (course['name'] as String).toLowerCase().contains(query) ||
          (course['code'] as String).toLowerCase().contains(query) ||
          (course['lecturer'] as String).toLowerCase().contains(query);
      return matchesDay && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredCourses;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Courses',
            style: AppTypography.h1.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.userRole == 'Lecturer'
                ? 'Manage assigned classes, sections, materials, and student rosters.'
                : 'Access active course materials, assignments, and lectures.',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.darkMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 20),

          // Search Field
          AppTextField(
            label: 'Search Courses',
            hint: 'Search by course name, code, or lecturer...',
            controller: _searchController,
            prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.darkSubtext),
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
          ),
          const SizedBox(height: 16),

          // Day Filter Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _dayFilters.map((day) {
                final isSelected = _selectedDay == day;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(day),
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
                          _selectedDay = day;
                        });
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),

          // Course Grid / List
          if (filtered.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Column(
                  children: [
                    const Icon(Icons.search_off_rounded, size: 48, color: AppColors.darkMuted),
                    const SizedBox(height: 12),
                    Text('No courses found', style: AppTypography.h3),
                    const SizedBox(height: 4),
                    Text('Try adjusting your search query or day filter.',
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
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final item = filtered[index];
                return _buildCourseCard(context, item);
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCourseCard(BuildContext context, Map<String, dynamic> item) {
    final double progress = item['progress'] as double;
    final int percent = (progress * 100).toInt();

    return AppCard(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.courseDetail,
          arguments: {
            'courseId': item['id'],
            'courseName': item['name'],
            'courseCode': item['code'],
            'lecturer': item['lecturer'],
            'time': item['time'],
            'day': item['day'],
            'room': item['room'],
            'userRole': widget.userRole,
          },
        );
      },
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item['color'] as Color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    item['symbol'] as String,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: item['textColor'] as Color,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['code'] as String,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkSubtext,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      item['name'] as String,
                      style: AppTypography.h3.copyWith(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.darkMuted),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.person_outline, size: 14, color: AppColors.darkMuted),
              const SizedBox(width: 4),
              Text(
                item['lecturer'] as String,
                style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 11),
              ),
              const Spacer(),
              const Icon(Icons.schedule, size: 14, color: AppColors.darkMuted),
              const SizedBox(width: 4),
              Text(
                '${item['day']} · ${item['time']}',
                style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Course Progress',
                style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontSize: 10),
              ),
              Text(
                '$percent%',
                style: AppTypography.caption.copyWith(
                  color: AppColors.selectedText,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: AppColors.darkInputBg,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.active),
            ),
          ),
        ],
      ),
    );
  }
}
