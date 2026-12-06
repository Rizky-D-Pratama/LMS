import 'package:flutter/material.dart';
import '../../core/layout/app_shell.dart';
import 'student_dashboard_screen.dart';
import 'lecturer_dashboard_screen.dart';
import 'admin_dashboard_screen.dart';
import '../courses/courses_list_screen.dart';
import '../tasks/tasks_list_screen.dart';
import '../profile/profile_screen.dart';

class DashboardMainScreen extends StatefulWidget {
  final String email;
  final String role;

  const DashboardMainScreen({
    super.key,
    this.email = 'student@domain.ac.id',
    this.role = 'Student',
  });

  @override
  State<DashboardMainScreen> createState() => _DashboardMainScreenState();
}

class _DashboardMainScreenState extends State<DashboardMainScreen> {
  int _currentBottomIndex = 0;
  late String _activeRole;

  @override
  void initState() {
    super.initState();
    _activeRole = _normalizeRole(widget.role);
  }

  String _normalizeRole(String role) {
    final lower = role.trim().toLowerCase();
    if (lower == 'lecturer') return 'Lecturer';
    if (lower == 'admin') return 'Admin';
    return 'Student';
  }

  Widget _buildHomeTab() {
    if (_activeRole == 'Lecturer') {
      return LecturerDashboardScreen(
        onGoToCourses: () => setState(() => _currentBottomIndex = 1),
        onGoToTasks: () => setState(() => _currentBottomIndex = 2),
      );
    } else if (_activeRole == 'Admin') {
      return const AdminDashboardScreen();
    } else {
      return StudentDashboardScreen(
        userEmail: widget.email,
        onGoToCourses: () => setState(() => _currentBottomIndex = 1),
        onGoToTasks: () => setState(() => _currentBottomIndex = 2),
      );
    }
  }

  Widget _buildActiveTabBody() {
    switch (_currentBottomIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return CoursesListScreen(userRole: _activeRole);
      case 2:
        return TasksListScreen(userRole: _activeRole);
      case 3:
        return ProfileScreen(
          userEmail: widget.email,
          userRole: _activeRole,
        );
      default:
        return _buildHomeTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      currentBottomIndex: _currentBottomIndex,
      onBottomTap: (index) {
        setState(() {
          _currentBottomIndex = index;
        });
      },
      title: 'LeMaSin',
      userRole: _activeRole,
      userEmail: widget.email,
      body: _buildActiveTabBody(),
    );
  }
}
