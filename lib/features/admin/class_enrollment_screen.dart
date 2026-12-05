import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_badge.dart';

class ClassEnrollmentScreen extends StatefulWidget {
  const ClassEnrollmentScreen({super.key});

  @override
  State<ClassEnrollmentScreen> createState() => _ClassEnrollmentScreenState();
}

class _ClassEnrollmentScreenState extends State<ClassEnrollmentScreen> {
  String _selectedClass = 'Database Systems - Class A';

  final List<String> _classes = [
    'Database Systems - Class A',
    'UI/UX Design - Class B',
    'Web Development - Class A',
  ];

  final List<Map<String, String>> _enrolledStudents = [
    {'name': 'Muhammad Hasbi', 'nim': '25050974036'},
    {'name': 'Ahmad Fauzi', 'nim': '25050974012'},
    {'name': 'Siti Nurhaliza', 'nim': '25050974088'},
  ];

  void _enrollNewStudent() {
    final nameCtrl = TextEditingController();
    final nimCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Enroll Student to $_selectedClass', style: const TextStyle(color: Colors.white, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(label: 'Student Name', controller: nameCtrl),
            const SizedBox(height: 12),
            AppTextField(label: 'Student NIM', controller: nimCtrl),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel', style: TextStyle(color: AppColors.darkMuted))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              if (nameCtrl.text.trim().isNotEmpty && nimCtrl.text.trim().isNotEmpty) {
                setState(() {
                  _enrolledStudents.add({'name': nameCtrl.text.trim(), 'nim': nimCtrl.text.trim()});
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Student enrolled to class!'), backgroundColor: AppColors.success));
              }
            },
            child: const Text('Enroll Student'),
          ),
        ],
      ),
    );
  }

  void _removeStudent(int idx) {
    final name = _enrolledStudents[idx]['name'];
    setState(() {
      _enrolledStudents.removeAt(idx);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name removed from class. Access revoked instantly.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Class Enrollment'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded, color: Colors.white), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select Target Class', style: AppTypography.label.copyWith(color: AppColors.darkMuted)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.darkInputBg,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: AppColors.darkFieldBorder),
                ),
                child: DropdownButton<String>(
                  isExpanded: true,
                  dropdownColor: AppColors.darkCard,
                  value: _selectedClass,
                  underline: const SizedBox(),
                  items: _classes.map((cls) {
                    return DropdownMenuItem(value: cls, child: Text(cls, style: const TextStyle(color: Colors.white, fontSize: 13)));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedClass = val);
                    }
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Lecturers assigned
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Assigned Lecturers', style: AppTypography.h3.copyWith(color: Colors.white)),
                        const Spacer(),
                        const AppBadge(label: '2 Lecturers', variant: AppBadgeVariant.purple),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('• Dr. Sinta Dewi, M.T. (Primary)', style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted)),
                    Text('• Ms. Nadia Putri, M.Ds.', style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted)),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Student enrollment list
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Enrolled Students', style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white)),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                    onPressed: _enrollNewStudent,
                    icon: const Icon(Icons.person_add_alt_1_rounded, size: 16),
                    label: const Text('Enroll Student', style: TextStyle(fontSize: 11)),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _enrolledStudents.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                itemBuilder: (context, idx) {
                  final s = _enrolledStudents[idx];
                  return AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s['name']!, style: AppTypography.label.copyWith(color: Colors.white, fontSize: 13)),
                              Text('NIM: ${s['nim']}', style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 10)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.person_remove_outlined, color: AppColors.error, size: 20),
                          tooltip: 'Remove student from class',
                          onPressed: () => _removeStudent(idx),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
