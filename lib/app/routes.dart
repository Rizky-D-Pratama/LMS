import 'package:flutter/material.dart';
import '../features/auth/welcome_screen.dart';
import '../features/auth/role_selection_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_student_screen.dart';
import '../features/auth/register_lecturer_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/dashboard/dashboard_main_screen.dart';
import '../features/courses/courses_list_screen.dart';
import '../features/courses/course_detail_screen.dart';
import '../features/tasks/tasks_list_screen.dart';
import '../features/assignment/assignment_detail_screen.dart';
import '../features/assessment/assessment_detail_screen.dart';
import '../features/assessment/assessment_player_screen.dart';
import '../features/assessment/assessment_result_screen.dart';
import '../features/assessment/assessment_editor_screen.dart';
import '../features/attendance/attendance_screen.dart';
import '../features/grades/grades_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/manual_book/manual_book_screen.dart';
import '../features/admin/lecturer_approvals_screen.dart';
import '../features/admin/user_management_screen.dart';
import '../features/admin/course_management_screen.dart';
import '../features/admin/class_enrollment_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String welcome = '/';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';
  static const String registerStudent = '/register-student';
  static const String registerLecturer = '/register-lecturer';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/dashboard';
  static const String courses = '/courses';
  static const String courseDetail = '/course-detail';
  static const String tasks = '/tasks';
  static const String assignmentDetail = '/assignment-detail';
  static const String assessmentDetail = '/assessment-detail';
  static const String assessmentPlayer = '/assessment-player';
  static const String assessmentResult = '/assessment-result';
  static const String assessmentEditor = '/assessment-editor';
  static const String attendance = '/attendance';
  static const String grades = '/grades';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
  static const String manualBook = '/manual-book';

  // Admin Routes
  static const String adminLecturerApprovals = '/admin/lecturer-approvals';
  static const String adminUserManagement = '/admin/user-management';
  static const String adminCourseManagement = '/admin/course-management';
  static const String adminClassEnrollment = '/admin/class-enrollment';

  static Map<String, WidgetBuilder> get routes => {
        welcome: (context) => const WelcomeScreen(),
        roleSelection: (context) => const RoleSelectionScreen(),
        login: (context) => const LoginScreen(),
        registerStudent: (context) => const RegisterStudentScreen(),
        registerLecturer: (context) => const RegisterLecturerScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
        courses: (context) => const CoursesListScreen(),
        tasks: (context) => const TasksListScreen(),
        assessmentPlayer: (context) => const AssessmentPlayerScreen(),
        assessmentEditor: (context) => const AssessmentEditorScreen(),
        attendance: (context) => const AttendanceScreen(),
        grades: (context) => const GradesScreen(),
        profile: (context) => const ProfileScreen(),
        notifications: (context) => const NotificationsScreen(),
        manualBook: (context) => const ManualBookScreen(),
        adminLecturerApprovals: (context) => const LecturerApprovalsScreen(),
        adminUserManagement: (context) => const UserManagementScreen(),
        adminCourseManagement: (context) => const CourseManagementScreen(),
        adminClassEnrollment: (context) => const ClassEnrollmentScreen(),
      };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == dashboard) {
      final args = settings.arguments as Map<String, dynamic>?;
      final email = args?['email'] as String? ?? 'student@domain.ac.id';
      final role = args?['role'] as String? ?? 'Student';
      return MaterialPageRoute(
        builder: (_) => DashboardMainScreen(email: email, role: role),
        settings: settings,
      );
    }
    if (settings.name == courseDetail) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => CourseDetailScreen(
          courseId: args?['courseId'] as String? ?? 'database',
          courseName: args?['courseName'] as String? ?? 'Database Systems',
          courseCode: args?['courseCode'] as String? ?? 'DBS101',
          lecturer: args?['lecturer'] as String? ?? 'Dr. Sinta Dewi',
          time: args?['time'] as String? ?? '08:00 - 09:40',
          day: args?['day'] as String? ?? 'Monday',
          room: args?['room'] as String? ?? 'Room B204',
          userRole: args?['userRole'] as String? ?? 'Student',
        ),
        settings: settings,
      );
    }
    if (settings.name == assignmentDetail) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => AssignmentDetailScreen(
          assignmentId: args?['assignmentId'] as String? ?? 'erd',
          userRole: args?['userRole'] as String? ?? 'Student',
        ),
        settings: settings,
      );
    }
    if (settings.name == assessmentDetail) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => AssessmentDetailScreen(
          assessmentId: args?['assessmentId'] as String? ?? 'quiz1',
          userRole: args?['userRole'] as String? ?? 'Student',
        ),
        settings: settings,
      );
    }
    if (settings.name == assessmentResult) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => AssessmentResultScreen(
          score: (args?['score'] as num?)?.toDouble() ?? 88.0,
          correctCount: args?['correctCount'] as int? ?? 22,
          totalQuestions: args?['totalQuestions'] as int? ?? 25,
          timeSpent: args?['timeSpent'] as int? ?? 1240,
        ),
        settings: settings,
      );
    }
    return null;
  }
}
