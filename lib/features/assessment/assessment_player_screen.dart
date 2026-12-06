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

    final List<Map<String, dynamic>> baseQuestions = [
      {
        'text': 'Which Normal Form (1NF) requires that all attributes in a relation contain only atomic (indivisible) values?',
        'options': ['First Normal Form (1NF)', 'Second Normal Form (2NF)', 'Third Normal Form (3NF)', 'Boyce-Codd Normal Form (BCNF)'],
        'correctOption': 0,
      },
      {
        'text': 'Which Normal Form eliminates partial functional dependencies (where a non-key attribute is dependent on only a part of a composite primary key)?',
        'options': ['First Normal Form (1NF)', 'Second Normal Form (2NF)', 'Third Normal Form (3NF)', 'Boyce-Codd Normal Form (BCNF)'],
        'correctOption': 1,
      },
      {
        'text': 'Which Normal Form eliminates transitive dependencies (where a non-key attribute depends on another non-key attribute)?',
        'options': ['First Normal Form (1NF)', 'Second Normal Form (2NF)', 'Third Normal Form (3NF)', 'Boyce-Codd Normal Form (BCNF)'],
        'correctOption': 2,
      },
      {
        'text': 'A relation is in Boyce-Codd Normal Form (BCNF) if and only if every determinant is a:',
        'options': ['Foreign Key', 'Candidate Key', 'Composite Key', 'Non-key Attribute'],
        'correctOption': 1,
      },
      {
        'text': 'In an Entity-Relationship Diagram (ERD), an entity represents:',
        'options': ['An action or verb', 'An object or concept that has data stored about it', 'A database index', 'A SQL query'],
        'correctOption': 1,
      },
      {
        'text': 'What does an ERD relationship depict?',
        'options': ['A primary key constraint', 'An association between two or more entities', 'A transaction log', 'A table column type'],
        'correctOption': 1,
      },
      {
        'text': 'What is the primary purpose of a Primary Key in a relational database?',
        'options': ['To speed up search queries', 'To uniquely identify each record in a table', 'To encrypt sensitive data', 'To link tables together'],
        'correctOption': 1,
      },
      {
        'text': 'Which key is used to establish a link between the data in two tables?',
        'options': ['Primary Key', 'Foreign Key', 'Alternate Key', 'Composite Key'],
        'correctOption': 1,
      },
      {
        'text': 'In SQL, which command is used to retrieve data from a database?',
        'options': ['GET', 'EXTRACT', 'SELECT', 'FETCH'],
        'correctOption': 2,
      },
      {
        'text': 'Which SQL JOIN returns all records when there is a match in either the left or the right table?',
        'options': ['INNER JOIN', 'LEFT JOIN', 'RIGHT JOIN', 'FULL OUTER JOIN'],
        'correctOption': 3,
      },
      {
        'text': 'Which SQL clause is used to filter records that fulfill a specified condition?',
        'options': ['GROUP BY', 'HAVING', 'WHERE', 'ORDER BY'],
        'correctOption': 2,
      },
      {
        'text': 'What do the ACID properties stand for in database transactions?',
        'options': ['Atomicity, Consistency, Isolation, Durability', 'Accuracy, Consistency, Indexing, Durability', 'Atomicity, concurrency, Isolation, Dependency', 'Access, Control, Isolation, Distribution'],
        'correctOption': 0,
      },
      {
        'text': 'What is the primary benefit of creating an index on a database column?',
        'options': ['Reduces storage space', 'Improves the speed of data retrieval operations', 'Ensures referential integrity', 'Automatically normalizes data'],
        'correctOption': 1,
      },
      {
        'text': 'Which SQL clause is used in conjunction with aggregate functions to filter groups of rows?',
        'options': ['WHERE', 'HAVING', 'FILTER', 'LIMIT'],
        'correctOption': 1,
      },
      {
        'text': 'In relational algebra, what does the selection operator (σ) do?',
        'options': ['Retrieves specified columns from a relation', 'Retrieves rows that satisfy a specified condition', 'Combines two relations', 'Renames relation attributes'],
        'correctOption': 1,
      },
      {
        'text': 'In relational algebra, what does the projection operator (π) do?',
        'options': ['Retrieves specified columns (attributes) from a relation', 'Filters rows based on a predicate', 'Computes Cartesian products', 'Performs set intersection'],
        'correctOption': 0,
      },
      {
        'text': 'Which SQL statements belong to Data Definition Language (DDL)?',
        'options': ['SELECT, INSERT, UPDATE', 'GRANT, REVOKE', 'CREATE, ALTER, DROP', 'COMMIT, ROLLBACK'],
        'correctOption': 2,
      },
      {
        'text': 'Which SQL statements belong to Data Manipulation Language (DML)?',
        'options': ['CREATE, DROP, ALTER', 'SELECT, INSERT, UPDATE, DELETE', 'GRANT, REVOKE', 'BEGIN, COMMIT'],
        'correctOption': 1,
      },
      {
        'text': 'What occurs during a database deadlock?',
        'options': ['The database server runs out of disk space', 'Two or more transactions are waiting for each other to release locks', 'A query execution exceeds its timeout limit', 'A table constraint fails validation'],
        'correctOption': 1,
      },
      {
        'text': 'What is a Cascade Delete in foreign key constraints?',
        'options': ['Deleting a parent record automatically deletes all matching child records', 'Preventing deletion of parent records if child records exist', 'Setting foreign key columns to NULL when parent is deleted', 'Backing up deleted records automatically'],
        'correctOption': 0,
      },
      {
        'text': 'What is a Candidate Key?',
        'options': ['A key that must always be null', 'A minimal set of attributes that can uniquely identify a tuple', 'The largest column in a table', 'A foreign key reference'],
        'correctOption': 1,
      },
      {
        'text': 'What is a Composite Primary Key?',
        'options': ['A primary key composed of a single auto-incrementing integer', 'A primary key composed of two or more attributes', 'A key shared across multiple databases', 'An encrypted primary key'],
        'correctOption': 1,
      },
      {
        'text': 'What does the Entity Integrity rule state?',
        'options': ['All foreign keys must reference valid primary keys', 'Primary key attributes cannot take null values', 'Every table must have at least 10 rows', 'Column names must be unique across databases'],
        'correctOption': 1,
      },
      {
        'text': 'What does Referential Integrity ensure?',
        'options': ['Every foreign key value must match a primary key value in the referenced table or be null', 'All table names are capitalized', 'Transactions are always atomic', 'Indexes are automatically re-built daily'],
        'correctOption': 0,
      },
      {
        'text': 'Which SQL aggregate function returns the number of rows matching a specified criterion?',
        'options': ['SUM()', 'AVG()', 'COUNT()', 'TOTAL()'],
        'correctOption': 2,
      },
    ];

    _questions = baseQuestions;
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
            Expanded(
              child: Text(
                _assessmentTitle,
                style: AppTypography.label.copyWith(color: Colors.white, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Soal ${_currentQuestionIndex + 1} / $_totalQuestions',
              style: AppTypography.label.copyWith(color: Colors.white, fontSize: 13),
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
