import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';

class AttendanceScreen extends StatefulWidget {
  final String userRole;

  const AttendanceScreen({
    super.key,
    this.userRole = 'Student',
  });

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isQrCheckedIn = false;
  bool _isSelfieUploaded = false;

  final List<Map<String, dynamic>> _attendanceHistory = [
    {
      'date': 'Oct 05, 2026',
      'course': 'Database Systems',
      'method': 'Dynamic QR',
      'status': 'Hadir',
      'badgeVariant': AppBadgeVariant.green,
      'time': '08:04 AM',
    },
    {
      'date': 'Oct 02, 2026',
      'course': 'UI/UX Design',
      'method': 'Selfie + GPS',
      'status': 'Hadir',
      'badgeVariant': AppBadgeVariant.green,
      'time': '10:02 AM',
    },
    {
      'date': 'Sep 28, 2026',
      'course': 'Web Development',
      'method': 'Manual Lecturer',
      'status': 'Izin',
      'badgeVariant': AppBadgeVariant.orange,
      'time': '13:00 PM',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showQrCheckInDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Scan Lecturer Dynamic QR', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 180,
              height: 180,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.qr_code_2_rounded, size: 140, color: Colors.black),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Align the QR code within the frame to record check-in.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.darkMuted, fontSize: 12),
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
              Navigator.pop(ctx);
              setState(() {
                _isQrCheckedIn = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Attendance recorded via Dynamic QR!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Simulate QR Scan'),
          ),
        ],
      ),
    );
  }

  void _showSelfieGpsDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Selfie + GPS Check-in', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              height: 160,
              decoration: BoxDecoration(
                color: AppColors.darkInputBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.darkBorder),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined, size: 40, color: AppColors.selectedText),
                  SizedBox(height: 8),
                  Text('Selfie Preview Frame', style: TextStyle(color: AppColors.darkMuted, fontSize: 12)),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.location_on, size: 12, color: AppColors.success),
                      SizedBox(width: 4),
                      Text('GPS Lat: -7.28, Lng: 112.73 (Accurate)', style: TextStyle(color: AppColors.success, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Selfie and GPS data will be submitted for lecturer verification.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.darkMuted, fontSize: 11),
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
              Navigator.pop(ctx);
              setState(() {
                _isSelfieUploaded = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Selfie + GPS submitted for lecturer verification!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Submit Selfie + GPS'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLecturer = widget.userRole == 'Lecturer' || widget.userRole == 'Admin';

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Class Attendance'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.active,
          labelColor: Colors.white,
          unselectedLabelColor: AppColors.darkMuted,
          tabs: [
            Tab(text: isLecturer ? 'Session Management' : 'Check-in'),
            const Tab(text: 'Attendance History'),
          ],
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            // Tab 1: Check-in or Session Management
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: isLecturer ? _buildLecturerSessionView(context) : _buildStudentCheckInView(context),
            ),

            // Tab 2: Attendance History
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildAttendanceHistoryView(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentCheckInView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Active Attendance Session',
          style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white),
        ),
        const SizedBox(height: 12),

        // Active Session Card
        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const AppBadge(label: 'Database Systems (DBS101)', variant: AppBadgeVariant.blue),
                  const Spacer(),
                  const AppBadge(label: 'Session Open', variant: AppBadgeVariant.green),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Meeting 05: Indexing & Query Optimization',
                style: AppTypography.h3.copyWith(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 4),
              Text(
                '08:00 - 09:40 · Lecturer: Dr. Sinta Dewi',
                style: AppTypography.caption.copyWith(color: AppColors.darkMuted),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: AppColors.darkBorder),
                      ),
                      onPressed: _showQrCheckInDialog,
                      icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                      label: const Text('Dynamic QR', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.interactive,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: _showSelfieGpsDialog,
                      icon: const Icon(Icons.camera_alt_outlined, size: 18),
                      label: const Text('Selfie + GPS', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        if (_isQrCheckedIn || _isSelfieUploaded) ...[
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isQrCheckedIn ? 'Recorded via Dynamic QR' : 'Selfie + GPS Pending Verification',
                        style: AppTypography.label.copyWith(color: Colors.white),
                      ),
                      Text(
                        'Check-in time: Today 08:04 AM',
                        style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLecturerSessionView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Manage Session', style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Session created! Students can now check-in.'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              icon: const Icon(Icons.add_rounded, size: 16),
              label: const Text('Open Session', style: TextStyle(fontSize: 11)),
            ),
          ],
        ),
        const SizedBox(height: 12),

        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Database Systems (DBS101)', style: AppTypography.h3.copyWith(color: Colors.white)),
              const SizedBox(height: 4),
              Text('28 / 32 Students Checked In', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.interactive),
                    onPressed: _showQrCheckInDialog,
                    icon: const Icon(Icons.qr_code_2_rounded, size: 16),
                    label: const Text('Display Fullscreen QR'),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.darkBorder)),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Session closed! Unpresent students marked Alpa.')),
                      );
                    },
                    child: const Text('Close Session'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceHistoryView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _attendanceHistory.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['course'] as String, style: AppTypography.label.copyWith(color: Colors.white)),
                      const SizedBox(height: 2),
                      Text('${item['date']} · ${item['time']} · ${item['method']}',
                          style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 10)),
                    ],
                  ),
                ),
                AppBadge(
                  label: item['status'] as String,
                  variant: item['badgeVariant'] as AppBadgeVariant,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
