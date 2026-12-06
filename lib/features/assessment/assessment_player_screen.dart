import 'package:flutter/material.dart';
import 'dart:async';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_badge.dart';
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
  final Set<int> _flaggedQuestions = {}; // questionIndex -> isFlagged
  final ScrollController _numberNavScrollController = ScrollController();

  Timer? _timer;
  final int _totalSeconds = 30 * 60; // 30 minutes
  int _secondsRemaining = 30 * 60;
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
        'options': ['Atomicity, Consistency, Isolation, Durability', 'Accuracy, Consistency, Indexing, Durability', 'Atomicity, Concurrency, Isolation, Dependency', 'Access, Control, Isolation, Distribution'],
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
    _numberNavScrollController.dispose();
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

  void _scrollToCurrentQuestionNumber() {
    if (_numberNavScrollController.hasClients) {
      final double targetOffset = (_currentQuestionIndex * 44.0) - 100;
      _numberNavScrollController.animateTo(
        targetOffset.clamp(0.0, _numberNavScrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  void _selectQuestion(int index) {
    setState(() {
      _currentQuestionIndex = index;
    });
    _scrollToCurrentQuestionNumber();
  }

  void _toggleFlagCurrentQuestion() {
    setState(() {
      if (_flaggedQuestions.contains(_currentQuestionIndex)) {
        _flaggedQuestions.remove(_currentQuestionIndex);
      } else {
        _flaggedQuestions.add(_currentQuestionIndex);
      }
    });
  }

  void _showQuestionNavigatorSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.darkCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.of(ctx).padding.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.darkBorder,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.iconBoxBlueBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.grid_view_rounded,
                            size: 20,
                            color: AppColors.iconBoxBlueText,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question Navigator',
                              style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 16),
                            ),
                            Text(
                              'Select a number to jump to question',
                              style: AppTypography.caption.copyWith(color: AppColors.darkMuted),
                            ),
                          ],
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: AppColors.darkMuted),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Status Legend
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.darkInputBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.darkBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildLegendItem(
                        color: AppColors.success,
                        label: 'Answered (${_answers.length})',
                        icon: Icons.check_circle,
                      ),
                      _buildLegendItem(
                        color: AppColors.warning,
                        label: 'Flagged (${_flaggedQuestions.length})',
                        icon: Icons.flag_rounded,
                      ),
                      _buildLegendItem(
                        color: AppColors.primary,
                        label: 'Active',
                        icon: Icons.play_circle_fill,
                      ),
                      _buildLegendItem(
                        color: AppColors.darkMuted,
                        label: 'Unanswered',
                        icon: Icons.radio_button_unchecked,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Grid of Questions (5 columns)
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.45,
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: _totalQuestions,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.15,
                    ),
                    itemBuilder: (context, idx) {
                      final bool isAnswered = _answers.containsKey(idx);
                      final bool isFlagged = _flaggedQuestions.contains(idx);
                      final bool isActive = idx == _currentQuestionIndex;

                      Color bg = AppColors.darkInputBg;
                      Color fg = AppColors.darkMuted;
                      Color border = AppColors.darkBorder;

                      if (isAnswered) {
                        bg = AppColors.selectedBg;
                        fg = AppColors.selectedText;
                        border = AppColors.selectedBorder;
                      }
                      if (isFlagged) {
                        border = AppColors.warning;
                      }
                      if (isActive) {
                        border = AppColors.primary;
                      }

                      return InkWell(
                        onTap: () {
                          _selectQuestion(idx);
                          Navigator.pop(ctx);
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: border,
                              width: isActive ? 2.0 : 1.0,
                            ),
                            boxShadow: isActive
                                ? [
                                    BoxShadow(
                                      color: AppColors.primary.withValues(alpha: 0.3),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Text(
                                  '${idx + 1}',
                                  style: AppTypography.label.copyWith(
                                    fontSize: 14,
                                    color: isActive ? Colors.white : fg,
                                    fontWeight: isActive || isAnswered || isFlagged
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (isAnswered)
                                const Positioned(
                                  top: 3,
                                  right: 3,
                                  child: Icon(
                                    Icons.check_circle,
                                    size: 10,
                                    color: AppColors.success,
                                  ),
                                ),
                              if (isFlagged)
                                const Positioned(
                                  bottom: 3,
                                  left: 3,
                                  child: Icon(
                                    Icons.flag_rounded,
                                    size: 11,
                                    color: AppColors.warning,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLegendItem({
    required Color color,
    required String label,
    required IconData icon,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTypography.caption.copyWith(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  void _confirmSubmitQuiz() {
    final int answeredCount = _answers.length;
    final int unansweredCount = _totalQuestions - answeredCount;
    final int flaggedCount = _flaggedQuestions.length;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.check_circle_outline_rounded, color: AppColors.primary, size: 24),
            const SizedBox(width: 10),
            const Text('Submit Assessment?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.darkInputBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.darkBorder),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text('$answeredCount / $_totalQuestions',
                            style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 2),
                        const Text('Answered', style: TextStyle(color: AppColors.darkMuted, fontSize: 11)),
                      ],
                    ),
                  ),
                  Container(width: 1, height: 26, color: AppColors.darkBorder),
                  Expanded(
                    child: Column(
                      children: [
                        Text('$flaggedCount',
                            style: const TextStyle(color: AppColors.warning, fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 2),
                        const Text('Flagged', style: TextStyle(color: AppColors.darkMuted, fontSize: 11)),
                      ],
                    ),
                  ),
                  Container(width: 1, height: 26, color: AppColors.darkBorder),
                  Expanded(
                    child: Column(
                      children: [
                        Text('$unansweredCount',
                            style: TextStyle(
                              color: unansweredCount > 0 ? AppColors.darkSubtext : AppColors.darkMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            )),
                        const SizedBox(height: 2),
                        const Text('Unanswered', style: TextStyle(color: AppColors.darkMuted, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Are you sure you want to finish and submit your assessment answers?',
              style: TextStyle(color: AppColors.darkMuted, fontSize: 13, height: 1.4),
            ),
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
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Review Again', style: TextStyle(color: AppColors.darkMuted, fontSize: 12)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    _forceSubmitQuiz();
                  },
                  child: const Text('Submit Answers', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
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
        'timeSpent': _totalSeconds - _secondsRemaining,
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
    final bool isCurrentFlagged = _flaggedQuestions.contains(_currentQuestionIndex);

    // Timer progress value starting full (1.0) and decreasing to 0.0 as time runs out
    final double timerProgress = (_secondsRemaining / _totalSeconds).clamp(0.0, 1.0);

    // Timer bar color: initially blue, orange when remaining <= 10%, red when remaining <= 5 seconds
    Color timerColor = AppColors.primary;
    if (_secondsRemaining <= 5) {
      timerColor = AppColors.error;
    } else if (_secondsRemaining <= (_totalSeconds * 0.1)) {
      timerColor = AppColors.warning;
    }

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkSecondary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          tooltip: 'Exit Assessment',
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                backgroundColor: AppColors.darkCard,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                title: const Text('Leave Assessment?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                content: const Text(
                  'The timer will continue running. Are you sure you want to go back?',
                  style: TextStyle(color: AppColors.darkMuted, fontSize: 13),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Cancel', style: TextStyle(color: AppColors.darkMuted)),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.pop(context);
                    },
                    child: const Text('Leave'),
                  ),
                ],
              ),
            );
          },
        ),
        title: Text(
          _assessmentTitle,
          style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 15),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          // Prominent Timer Badge
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.iconBoxPurpleBg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.iconBoxPurpleText.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.timer_outlined, size: 15, color: AppColors.iconBoxPurpleText),
                const SizedBox(width: 5),
                Text(
                  _formatTimer(_secondsRemaining),
                  style: AppTypography.label.copyWith(
                    color: AppColors.iconBoxPurpleText,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Timer Progress Bar: running/increasing from left to right (0.0 to 1.0)
            LinearProgressIndicator(
              value: timerProgress,
              minHeight: 4,
              backgroundColor: AppColors.darkInputBg,
              valueColor: AlwaysStoppedAnimation<Color>(timerColor),
            ),

            // Prominent Navigasi Soal Section (Horizontal Number Strip + Button)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: const BoxDecoration(
                color: AppColors.darkSecondary,
                border: Border(bottom: BorderSide(color: AppColors.darkBorder, width: 1)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const AppBadge(
                            label: 'QUESTION',
                            variant: AppBadgeVariant.blue,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'No. ${_currentQuestionIndex + 1} of $_totalQuestions',
                            style: AppTypography.label.copyWith(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      // EXPLICIT & PROMINENT QUESTION NAVIGATOR BUTTON
                      InkWell(
                        onTap: _showQuestionNavigatorSheet,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.selectedBg,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.selectedBorder, width: 1),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.grid_view_rounded,
                                size: 15,
                                color: AppColors.selectedText,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Question Navigator',
                                style: AppTypography.label.copyWith(
                                  color: AppColors.selectedText,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '${_answers.length}/$_totalQuestions',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Horizontal Quick Number Selector (1..25)
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      controller: _numberNavScrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: _totalQuestions,
                      separatorBuilder: (context, index) => const SizedBox(width: 8),
                      itemBuilder: (context, idx) {
                        final bool isAnswered = _answers.containsKey(idx);
                        final bool isFlagged = _flaggedQuestions.contains(idx);
                        final bool isActive = idx == _currentQuestionIndex;

                        Color bg = AppColors.darkInputBg;
                        Color fg = AppColors.darkMuted;
                        Color border = AppColors.darkBorder;

                        if (isAnswered) {
                          bg = AppColors.selectedBg;
                          fg = AppColors.selectedText;
                          border = AppColors.selectedBorder;
                        }
                        if (isFlagged) {
                          border = AppColors.warning;
                        }
                        if (isActive) {
                          bg = AppColors.primary;
                          fg = Colors.white;
                          border = AppColors.primary;
                        }

                        return InkWell(
                          onTap: () => _selectQuestion(idx),
                          borderRadius: BorderRadius.circular(8),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: border, width: isActive ? 1.5 : 1.0),
                            ),
                            child: Stack(
                              children: [
                                Center(
                                  child: Text(
                                    '${idx + 1}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: isActive || isAnswered || isFlagged
                                          ? FontWeight.bold
                                          : FontWeight.w500,
                                      color: fg,
                                    ),
                                  ),
                                ),
                                if (isAnswered && !isActive)
                                  Positioned(
                                    top: 2,
                                    right: 2,
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: AppColors.success,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                if (isFlagged)
                                  Positioned(
                                    bottom: 2,
                                    left: 2,
                                    child: Icon(
                                      Icons.flag_rounded,
                                      size: 10,
                                      color: AppColors.warning,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Question Content Area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Question Box Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.darkCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.darkBorder, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'QUESTION ${_currentQuestionIndex + 1}',
                                style: AppTypography.eyebrow.copyWith(
                                  color: AppColors.selectedText,
                                  fontSize: 10,
                                ),
                              ),
                              const Spacer(),
                              // Subtle Flag Question Button
                              InkWell(
                                onTap: _toggleFlagCurrentQuestion,
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: isCurrentFlagged
                                        ? AppColors.warning.withValues(alpha: 0.15)
                                        : AppColors.darkInputBg,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: isCurrentFlagged
                                          ? AppColors.warning
                                          : AppColors.darkBorder,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isCurrentFlagged
                                            ? Icons.flag_rounded
                                            : Icons.outlined_flag_rounded,
                                        size: 14,
                                        color: isCurrentFlagged
                                            ? AppColors.warning
                                            : AppColors.darkMuted,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        isCurrentFlagged ? 'Flagged' : 'Flag Question',
                                        style: AppTypography.caption.copyWith(
                                          color: isCurrentFlagged
                                              ? AppColors.warning
                                              : AppColors.darkMuted,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            qData['text'] as String,
                            style: AppTypography.h3.copyWith(
                              fontSize: 16,
                              height: 1.5,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      'Select the single best answer:',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.darkMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),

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
                                if (_answers[_currentQuestionIndex] == optIdx) {
                                  _answers.remove(_currentQuestionIndex); // Deselect if already selected
                                } else {
                                  _answers[_currentQuestionIndex] = optIdx;
                                }
                              });
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isOptionSelected
                                    ? AppColors.selectedBg
                                    : AppColors.darkCard,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isOptionSelected
                                      ? AppColors.selectedBorder
                                      : AppColors.darkBorder,
                                  width: isOptionSelected ? 1.5 : 1.0,
                                ),
                              ),
                              child: Row(
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 150),
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: isOptionSelected
                                          ? AppColors.primary
                                          : AppColors.darkInputBg,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: isOptionSelected
                                            ? AppColors.primary
                                            : AppColors.darkBorder,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        optionLetter,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: isOptionSelected
                                              ? Colors.white
                                              : AppColors.darkMuted,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      options[optIdx],
                                      style: AppTypography.bodyMedium.copyWith(
                                        fontSize: 14,
                                        color: isOptionSelected
                                            ? Colors.white
                                            : AppColors.darkText,
                                        fontWeight: isOptionSelected
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    isOptionSelected
                                        ? Icons.radio_button_checked_rounded
                                        : Icons.radio_button_off_rounded,
                                    size: 20,
                                    color: isOptionSelected
                                        ? AppColors.primary
                                        : AppColors.darkBorder,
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

      // Bottom Action Bar with proper bottom padding for system navigation bar / gesture bar
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).padding.bottom + 16),
        decoration: const BoxDecoration(
          color: AppColors.darkSecondary,
          border: Border(top: BorderSide(color: AppColors.darkBorder, width: 1)),
        ),
        child: Row(
          children: [
            // Previous Button
            if (_currentQuestionIndex > 0)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  side: const BorderSide(color: AppColors.darkBorder),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                ),
                onPressed: () {
                  _selectQuestion(_currentQuestionIndex - 1);
                },
                icon: const Icon(Icons.arrow_back_rounded, size: 16, color: Colors.white),
                label: const Text('Previous', style: TextStyle(color: Colors.white, fontSize: 13)),
              )
            else
              const SizedBox.shrink(),

            const Spacer(),

            // Next or Submit Button
            if (_currentQuestionIndex < _totalQuestions - 1)
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                ),
                onPressed: () {
                  _selectQuestion(_currentQuestionIndex + 1);
                },
                icon: const Text('Next', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                label: const Icon(Icons.arrow_forward_rounded, size: 16),
              )
            else
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                ),
                onPressed: _confirmSubmitQuiz,
                icon: const Icon(Icons.check_circle_rounded, size: 16),
                label: const Text('Submit Assessment', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ),
          ],
        ),
      ),
    );
  }
}
