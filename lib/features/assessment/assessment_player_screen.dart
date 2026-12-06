import 'package:flutter/material.dart';
import 'dart:async';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../app/routes.dart';

class AssessmentPlayerScreen extends StatefulWidget {
  final String? assessmentId;

  const AssessmentPlayerScreen({super.key, this.assessmentId});

  @override
  State<AssessmentPlayerScreen> createState() => _AssessmentPlayerScreenState();
}

class _AssessmentPlayerScreenState extends State<AssessmentPlayerScreen> {
  int _currentQuestionIndex = 0;
  final int _totalQuestions = 25;
  final Map<int, int> _answers = {}; // questionIndex -> selectedOptionIndex (0..3)

  Timer? _timer;
  int _secondsRemaining = 30 * 60; // 30 minutes
  String _assessmentTitle = 'Assessment';
  List<Map<String, dynamic>> _questions = [];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initQuestions();
  }

  void _initQuestions() {
    if (_questions.isNotEmpty) return;

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final assessmentId = args?['assessmentId'] as String? ?? widget.assessmentId ?? 'quiz1';

    if (assessmentId == 'pre') {
      _assessmentTitle = 'Pre-Test Assessment';
    } else if (assessmentId == 'post') {
      _assessmentTitle = 'Post-Test Assessment';
    } else {
      _assessmentTitle = 'Assessment 1: ERD & Relational Quiz';
    }

    _questions = List.generate(25, (i) {
      return {
        'text': '[$_assessmentTitle] Question ${i + 1}: Which of the following database normal forms eliminates transitive dependencies?',
        'options': [
          'First Normal Form (1NF)',
          'Second Normal Form (2NF)',
          'Third Normal Form (3NF)',
          'Boyce-Codd Normal Form (BCNF)',
        ],
        'correctOption': 2, // 3NF
      };
    });
    setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        if (mounted) {
          setState(() {
            _secondsRemaining--;
          });
        }
      } else {
        _timer?.cancel();
        _forceSubmitQuiz();
      }
    });
  }

  String _formatTimer(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _showQuestionNavigatorSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Question Navigator', style: AppTypography.h3.copyWith(color: Colors.white)),
                IconButton(
                  icon: const Icon(Icons.close_rounded, color: AppColors.darkMuted),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              itemCount: _totalQuestions,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, idx) {
                final bool isAnswered = _answers.containsKey(idx);
                final bool isActive = idx == _currentQuestionIndex;

                Color bg = AppColors.darkInputBg;
                Color fg = AppColors.darkMuted;
                Color border = AppColors.darkBorder;

                if (isAnswered) {
                  bg = AppColors.selectedBg;
                  fg = AppColors.selectedText;
                  border = AppColors.selectedBorder;
                }
                if (isActive) {
                  border = AppColors.active;
                }

                return InkWell(
                  onTap: () {
                    setState(() {
                      _currentQuestionIndex = idx;
                    });
                    Navigator.pop(ctx);
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: border, width: isActive ? 2 : 1),
                    ),
                    child: Center(
                      child: Text(
                        '${idx + 1}',
                        style: AppTypography.label.copyWith(
                          color: fg,
                          fontWeight: isActive || isAnswered ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _confirmSubmitQuiz() {
    final int answeredCount = _answers.length;
    final int unansweredCount = _totalQuestions - answeredCount;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Submit Assessment?', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Answered Questions: $answeredCount / $_totalQuestions',
                style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Unanswered Questions: $unansweredCount',
                style: TextStyle(color: unansweredCount > 0 ? AppColors.warning : AppColors.darkMuted)),
            const SizedBox(height: 12),
            const Text('Are you sure you want to finish and submit your answers?',
                style: TextStyle(color: AppColors.darkMuted, fontSize: 12)),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.darkBorder),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Continue Quiz', style: TextStyle(color: AppColors.darkMuted)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    _forceSubmitQuiz();
                  },
                  child: const Text('Confirm Submit'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _forceSubmitQuiz() {
    int correctCount = 0;
    _answers.forEach((qIdx, selectedOpt) {
      if (_questions.isNotEmpty && _questions[qIdx]['correctOption'] == selectedOpt) {
        correctCount++;
      }
    });

    final double score = (correctCount / _totalQuestions) * 100;

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.assessmentResult,
      arguments: {
        'score': score,
        'correctCount': correctCount,
        'totalQuestions': _totalQuestions,
        'timeSpent': 30 * 60 - _secondsRemaining,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.darkBackground,
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final qData = _questions[_currentQuestionIndex];
    final List<String> options = qData['options'] as List<String>;
    final int? selectedOption = _answers[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkSecondary,
        elevation: 0,
        title: Row(
          children: [
            Text(
              'Soal ${_currentQuestionIndex + 1} / $_totalQuestions',
              style: AppTypography.label.copyWith(color: Colors.white, fontSize: 14),
            ),
            const Spacer(),
            const Icon(Icons.timer_outlined, size: 16, color: AppColors.selectedText),
            const SizedBox(width: 4),
            Text(
              _formatTimer(_secondsRemaining),
              style: AppTypography.label.copyWith(
                color: AppColors.selectedText,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view_rounded, color: Colors.white),
            tooltip: 'Question List',
            onPressed: _showQuestionNavigatorSheet,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Bar
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _totalQuestions,
              minHeight: 4,
              backgroundColor: AppColors.darkInputBg,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.active),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Question Box
                    Container(
                      padding: const EdgeInsets.all(20),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.darkCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.darkBorder),
                      ),
                      child: Text(
                        qData['text'] as String,
                        style: AppTypography.h3.copyWith(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Options List
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: options.length,
                      itemBuilder: (context, optIdx) {
                        final bool isOptionSelected = selectedOption == optIdx;
                        final String optionLetter = String.fromCharCode(65 + optIdx); // A, B, C, D

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _answers[_currentQuestionIndex] = optIdx;
                              });
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isOptionSelected ? AppColors.selectedBg : AppColors.darkCard,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isOptionSelected ? AppColors.selectedBorder : AppColors.darkBorder,
                                  width: isOptionSelected ? 1.5 : 1.0,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: isOptionSelected
                                          ? AppColors.primary
                                          : AppColors.darkInputBg,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        optionLetter,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: isOptionSelected ? Colors.white : AppColors.darkMuted,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      options[optIdx],
                                      style: AppTypography.bodySmall.copyWith(
                                        fontSize: 13,
                                        color: isOptionSelected
                                            ? Colors.white
                                            : Theme.of(context).colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: AppColors.darkSecondary,
          border: Border(top: BorderSide(color: AppColors.darkBorder)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _currentQuestionIndex > 0
                ? OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      side: const BorderSide(color: AppColors.darkBorder),
                    ),
                    onPressed: () {
                      setState(() {
                        _currentQuestionIndex--;
                      });
                    },
                    icon: const Icon(Icons.arrow_back_rounded, size: 16),
                    label: const Text('Previous'),
                  )
                : const SizedBox.shrink(),
            _currentQuestionIndex < _totalQuestions - 1
                ? ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.interactive,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    onPressed: () {
                      setState(() {
                        _currentQuestionIndex++;
                      });
                    },
                    icon: const Text('Next'),
                    label: const Icon(Icons.arrow_forward_rounded, size: 16),
                  )
                : ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    onPressed: _confirmSubmitQuiz,
                    icon: const Icon(Icons.check_circle_rounded, size: 16),
                    label: const Text('Submit Quiz'),
                  ),
          ],
        ),
      ),
    );
  }
}
