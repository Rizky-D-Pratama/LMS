import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_badge.dart';

class LecturerApprovalsScreen extends StatefulWidget {
  const LecturerApprovalsScreen({super.key});

  @override
  State<LecturerApprovalsScreen> createState() => _LecturerApprovalsScreenState();
}

class _LecturerApprovalsScreenState extends State<LecturerApprovalsScreen> {
  final List<Map<String, String>> _pendingRequests = [
    {
      'id': 'l1',
      'name': 'Dr. Budi Santoso, M.Kom.',
      'nip': '198703152012011002',
      'email': 'budi.santoso@unesa.ac.id',
      'date': 'Oct 04, 2026',
    },
    {
      'id': 'l2',
      'name': 'Prof. Dr. Retno Wulandari',
      'nip': '197508201999032001',
      'email': 'retno.wulandari@unesa.ac.id',
      'date': 'Oct 03, 2026',
    },
    {
      'id': 'l3',
      'name': 'Ir. Bambang Wijaya, M.T.',
      'nip': '198111102008121003',
      'email': 'bambang.wijaya@unesa.ac.id',
      'date': 'Oct 01, 2026',
    },
  ];

  void _approveLecturer(int index) {
    final name = _pendingRequests[index]['name'];
    setState(() {
      _pendingRequests.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name has been approved as Lecturer!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _rejectLecturer(int index) {
    final name = _pendingRequests[index]['name'];
    setState(() {
      _pendingRequests.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name registration request rejected.'),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Lecturer Approvals'),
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
              Text('Pending Lecturer Applications', style: AppTypography.h1.copyWith(fontSize: 20, color: Colors.white)),
              const SizedBox(height: 4),
              Text('Review registration requests before granting Lecturer access role.', style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted)),
              const SizedBox(height: 20),

              if (_pendingRequests.isEmpty) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(Icons.check_circle_outline, size: 48, color: AppColors.success),
                        SizedBox(height: 12),
                        Text('No pending approvals', style: TextStyle(color: Colors.white, fontSize: 16)),
                        SizedBox(height: 4),
                        Text('All lecturer application requests have been processed.', style: TextStyle(color: AppColors.darkMuted, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _pendingRequests.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 14),
                  itemBuilder: (context, idx) {
                    final req = _pendingRequests[idx];
                    return AppCard(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(req['name']!, style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 15)),
                              const Spacer(),
                              const AppBadge(label: 'Pending Approval', variant: AppBadgeVariant.orange),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('NIP: ${req['nip']}', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
                          Text('Email: ${req['email']}', style: AppTypography.caption.copyWith(color: AppColors.darkMuted)),
                          Text('Submitted: ${req['date']}', style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontSize: 10)),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.error)),
                                  onPressed: () => _rejectLecturer(idx),
                                  child: const Text('Reject', style: TextStyle(color: AppColors.error)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
                                  onPressed: () => _approveLecturer(idx),
                                  child: const Text('Approve'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
