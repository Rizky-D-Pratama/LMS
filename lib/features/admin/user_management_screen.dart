import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_badge.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  final List<Map<String, String>> _users = [
    {
      'id': 'u1',
      'name': 'Muhammad Hasbi',
      'role': 'Student',
      'identity': '25050974036',
      'email': '25050974036@mhs.unesa.ac.id',
    },
    {
      'id': 'u2',
      'name': 'Dr. Sinta Dewi',
      'role': 'Lecturer',
      'identity': '198501012010121001',
      'email': '25050974003@dosen.unesa.ac.id',
    },
    {
      'id': 'u3',
      'name': 'System Administrator',
      'role': 'Admin',
      'identity': 'ADM-001',
      'email': 'admin@unesa.ac.id',
    },
  ];

  void _showCorrectionDialog(Map<String, String> user) {
    final nameCtrl = TextEditingController(text: user['name']);
    final idCtrl = TextEditingController(text: user['identity']);
    final reasonCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Correct Identity: ${user['name']}', style: const TextStyle(color: Colors.white, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(
              label: 'Official Name',
              controller: nameCtrl,
            ),
            const SizedBox(height: 12),
            AppTextField(
              label: user['role'] == 'Lecturer' ? 'Lecturer NIP' : 'Student NIM',
              controller: idCtrl,
            ),
            const SizedBox(height: 12),
            AppTextField(
              label: 'Reason for Correction (Mandatory Audit Log)',
              hint: 'e.g., Fixing typographical error in official name',
              controller: reasonCtrl,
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
              if (reasonCtrl.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Reason for correction is required for audit log!'), backgroundColor: AppColors.error),
                );
                return;
              }

              setState(() {
                user['name'] = nameCtrl.text.trim();
                user['identity'] = idCtrl.text.trim();
              });

              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Identity corrected & audit log recorded!'), backgroundColor: AppColors.success),
              );
            },
            child: const Text('Save Correction'),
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
        title: const Text('User Management'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: _users.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, idx) {
            final user = _users[idx];
            return AppCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(user['name']!, style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 15)),
                      const Spacer(),
                      AppBadge(
                        label: user['role']!,
                        variant: user['role'] == 'Admin'
                            ? AppBadgeVariant.red
                            : user['role'] == 'Lecturer'
                                ? AppBadgeVariant.purple
                                : AppBadgeVariant.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('ID: ${user['identity']} · ${user['email']}', style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 11)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          side: const BorderSide(color: AppColors.darkBorder),
                        ),
                        onPressed: () => _showCorrectionDialog(user),
                        icon: const Icon(Icons.edit_note_rounded, size: 16),
                        label: const Text('Correct Identity', style: TextStyle(fontSize: 11)),
                      ),
                    ],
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
