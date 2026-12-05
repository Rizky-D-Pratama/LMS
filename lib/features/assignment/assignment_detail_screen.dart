import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_badge.dart';

class AssignmentDetailScreen extends StatefulWidget {
  final String assignmentId;
  final String userRole;

  const AssignmentDetailScreen({
    super.key,
    this.assignmentId = 'erd',
    this.userRole = 'Student',
  });

  @override
  State<AssignmentDetailScreen> createState() => _AssignmentDetailScreenState();
}

class _AssignmentDetailScreenState extends State<AssignmentDetailScreen> {
  final _submissionTextController = TextEditingController();
  final List<String> _attachedFiles = [];
  bool _isSubmitted = false;
  bool _isSubmitting = false;

  // Lecturer grading controllers
  final _scoreController = TextEditingController(text: '88');
  final _feedbackController = TextEditingController(text: 'Good normalization structure and ERD notation.');

  @override
  void dispose() {
    _submissionTextController.dispose();
    _scoreController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  void _handleSubmitAssignment() {
    if (_submissionTextController.text.trim().isEmpty && _attachedFiles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter text submission or attach at least one file.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _isSubmitted = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Assignment submission recorded successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isLecturer = widget.userRole == 'Lecturer' || widget.userRole == 'Admin';

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Assignment Detail'),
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
              // Header Card
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const AppBadge(label: 'Database Systems', variant: AppBadgeVariant.blue),
                        const Spacer(),
                        const AppBadge(label: 'Max Score: 100', variant: AppBadgeVariant.neutral),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Entity Relationship Diagram (ERD)',
                      style: AppTypography.h1.copyWith(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.access_time_rounded, size: 14, color: AppColors.darkMuted),
                        const SizedBox(width: 4),
                        Text(
                          'Due Date: Tomorrow, 23:59',
                          style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(color: AppColors.darkBorder),
                    const SizedBox(height: 12),
                    Text(
                      'Instructions:',
                      style: AppTypography.label.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Design a normalized ERD for a university library management system. Include entities, attributes, primary keys, foreign keys, and cardinalities (1:1, 1:N, N:M). Ensure 3NF normalization.',
                      style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              if (isLecturer) ...[
                _buildLecturerGradingView(context),
              ] else ...[
                _buildStudentSubmissionView(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudentSubmissionView(BuildContext context) {
    if (_isSubmitted) {
      return AppCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle_rounded, size: 32, color: AppColors.success),
            ),
            const SizedBox(height: 16),
            Text(
              'Submission Received!',
              style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white),
            ),
            const SizedBox(height: 6),
            Text(
              'Your assignment was submitted on time. You can edit your submission before the due date.',
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted),
            ),
            const SizedBox(height: 20),
            AppButton(
              text: 'Edit Submission',
              variant: AppButtonVariant.outline,
              onPressed: () {
                setState(() {
                  _isSubmitted = false;
                });
              },
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Submission',
          style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white),
        ),
        const SizedBox(height: 12),

        // Text Answer Input
        AppTextField(
          label: 'Submission Text / Notes',
          hint: 'Enter any text response or notes for your lecturer...',
          controller: _submissionTextController,
          maxLines: 4,
        ),
        const SizedBox(height: 18),

        // File Attachment Upload Area
        Text(
          'Attach Files (Max 5 files, 100 MB per file)',
          style: AppTypography.label.copyWith(color: const Color(0xFFC0CADD), fontSize: 12),
        ),
        const SizedBox(height: 8),

        InkWell(
          onTap: () {
            setState(() {
              if (_attachedFiles.length < 5) {
                _attachedFiles.add('Library_System_ERD_v${_attachedFiles.length + 1}.pdf');
              }
            });
          },
          borderRadius: BorderRadius.circular(11),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF192335),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: const Color(0xFF455573), style: BorderStyle.solid),
            ),
            child: Column(
              children: [
                const Icon(Icons.cloud_upload_outlined, size: 36, color: AppColors.blueChipText),
                const SizedBox(height: 8),
                Text(
                  'Tap to simulate file upload',
                  style: AppTypography.label.copyWith(color: AppColors.blueChipText, fontSize: 12),
                ),
                Text(
                  'PDF, PNG, JPEG, ZIP up to 100 MB',
                  style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontSize: 10),
                ),
              ],
            ),
          ),
        ),

        if (_attachedFiles.isNotEmpty) ...[
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _attachedFiles.length,
            itemBuilder: (context, idx) {
              return Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.darkInputBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.darkBorder),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.attach_file_rounded, size: 16, color: AppColors.selectedText),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _attachedFiles[idx],
                        style: AppTypography.caption.copyWith(color: Colors.white, fontSize: 11),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 16, color: AppColors.error),
                      onPressed: () {
                        setState(() {
                          _attachedFiles.removeAt(idx);
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],

        const SizedBox(height: 24),

        AppButton(
          text: 'Submit Assignment',
          trailingIcon: Icons.arrow_forward_rounded,
          isLoading: _isSubmitting,
          onPressed: _handleSubmitAssignment,
        ),
      ],
    );
  }

  Widget _buildLecturerGradingView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Student Submissions (28 / 32 Submitted)',
          style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white),
        ),
        const SizedBox(height: 12),

        // Selected Student Submission Detail Card
        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.iconBoxBlueBg,
                    child: Text('MH', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Muhammad Hasbi', style: AppTypography.h3.copyWith(fontSize: 14)),
                      Text('NIM: 25050974036 · Submitted Yesterday 20:14',
                          style: AppTypography.caption.copyWith(color: AppColors.darkMuted, fontSize: 10)),
                    ],
                  ),
                  const Spacer(),
                  const AppBadge(label: 'Submitted', variant: AppBadgeVariant.green),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(color: AppColors.darkBorder),
              const SizedBox(height: 10),
              Text('Attached Submission File:', style: AppTypography.caption.copyWith(color: AppColors.darkSubtext)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.darkInputBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.picture_as_pdf_outlined, color: AppColors.selectedText, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text('Hasbi_Library_System_ERD.pdf', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                    Icon(Icons.download_rounded, color: AppColors.darkMuted, size: 18),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Score & Feedback Form
              AppTextField(
                label: 'Grade Score (0 - 100)',
                controller: _scoreController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 14),
              AppTextField(
                label: 'Lecturer Feedback',
                controller: _feedbackController,
                maxLines: 3,
              ),
              const SizedBox(height: 18),

              AppButton(
                text: 'Save Grade & Feedback',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Grade and feedback saved successfully!'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
