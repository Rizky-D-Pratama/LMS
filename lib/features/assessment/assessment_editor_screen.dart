import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';

class AssessmentEditorScreen extends StatefulWidget {
  const AssessmentEditorScreen({super.key});

  @override
  State<AssessmentEditorScreen> createState() => _AssessmentEditorScreenState();
}

class _AssessmentEditorScreenState extends State<AssessmentEditorScreen> {
  int _activeQuestionIndex = 0;
  final List<Map<String, dynamic>> _questions = List.generate(5, (i) {
    return {
      'text': 'Question ${i + 1} text goes here...',
      'optionA': 'Option A',
      'optionB': 'Option B',
      'optionC': 'Option C',
      'optionD': 'Option D',
      'correctIndex': 0,
    };
  });

  @override
  Widget build(BuildContext context) {
    final q = _questions[_activeQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Quiz Question Editor'),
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
              Text(
                'Question Grid (1 - 25 Questions Allowed)',
                style: AppTypography.label.copyWith(color: AppColors.darkMuted),
              ),
              const SizedBox(height: 10),

              // Question Selection Pills
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _questions.length,
                  itemBuilder: (context, idx) {
                    final isSelected = idx == _activeQuestionIndex;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text('Soal ${idx + 1}'),
                        backgroundColor: isSelected ? AppColors.primary : AppColors.darkInputBg,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : AppColors.darkMuted,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 12,
                        ),
                        onPressed: () {
                          setState(() {
                            _activeQuestionIndex = idx;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Question Editor Form
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Editing Question ${_activeQuestionIndex + 1}', style: AppTypography.h3.copyWith(color: Colors.white)),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: 'Question Text',
                      hint: 'Enter prompt or problem text...',
                      maxLines: 3,
                      onChanged: (val) => q['text'] = val,
                    ),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: 'Option A',
                      hint: 'Option A text',
                      onChanged: (val) => q['optionA'] = val,
                    ),
                    const SizedBox(height: 10),
                    AppTextField(
                      label: 'Option B',
                      hint: 'Option B text',
                      onChanged: (val) => q['optionB'] = val,
                    ),
                    const SizedBox(height: 10),
                    AppTextField(
                      label: 'Option C',
                      hint: 'Option C text',
                      onChanged: (val) => q['optionC'] = val,
                    ),
                    const SizedBox(height: 10),
                    AppTextField(
                      label: 'Option D',
                      hint: 'Option D text',
                      onChanged: (val) => q['optionD'] = val,
                    ),
                    const SizedBox(height: 18),

                    Text('Correct Answer Option', style: AppTypography.label.copyWith(color: const Color(0xFFC0CADD))),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(4, (optIdx) {
                        final isCorrect = q['correctIndex'] == optIdx;
                        final letter = String.fromCharCode(65 + optIdx);
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: isCorrect ? AppColors.success : AppColors.darkInputBg,
                                side: BorderSide(color: isCorrect ? AppColors.success : AppColors.darkBorder),
                              ),
                              onPressed: () {
                                setState(() {
                                  q['correctIndex'] = optIdx;
                                });
                              },
                              child: Text(
                                letter,
                                style: TextStyle(
                                  color: isCorrect ? Colors.white : AppColors.darkMuted,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              AppButton(
                text: 'Save Quiz Configuration',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Quiz questions updated successfully!'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
