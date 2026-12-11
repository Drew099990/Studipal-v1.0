import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/document_actions.dart';

class Combined extends StatefulWidget {
  const Combined({super.key, required this.questions});

  final List<QuizData> questions;

  @override
  State<Combined> createState() => _CombinedState();
}

class _CombinedState extends State<Combined> {
  bool darkMode = false;
  final Map<int, String> _selectedAnswers = {};

  @override
  void initState() {
    super.initState();

    final themeBox = Hive.box('theme');

    if (themeBox.isEmpty) {
      themeBox.put('dark', darkMode);
    }

    darkMode = themeBox.get('dark', defaultValue: false);
  }

  @override
  Widget build(BuildContext context) {
    final questionCount = widget.questions.length;

    return Scaffold(
      body: Container(
        color: darkMode ? const Color.fromARGB(146, 6, 25, 61) : Colors.white,
        child: SafeArea(
          child: Container(
            color: darkMode
                ? const Color.fromARGB(184, 5, 10, 27)
                : Colors.white,
            child: questionCount == 0
                ? const Center(child: Text('No questions were generated.'))
                : ListView.builder(
                    itemCount: (questionCount * 2) + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _buildHeader(context);
                      }
                      if (index <= questionCount) {
                        return _buildMultipleChoice(index);
                      }
                      return _buildEssay(index - questionCount);
                    },
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Opacity(
          opacity: 0.8,
          child: Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(
                width: 3,
                color: darkMode ? Colors.white24 : Colors.black26,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    Icons.arrow_back,
                    color: darkMode ? Colors.white70 : Colors.black45,
                  ),
                ),
                Row(
                  children: [
                    const Text(
                      'Studi',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'Pal',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: darkMode ? Colors.white70 : Colors.black45,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.menu_book_rounded,
                      color: darkMode ? Colors.white70 : Colors.black45,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Text(
          ' COMBINED QUESTIONS',
          style: TextStyle(color: darkMode ? Colors.white30 : Colors.black26),
        ),
        const Divider(),
        const SizedBox(height: 10),
        _buildSectionTitle(
          'Multiple Choice section',
          '${widget.questions.length} questions',
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildMultipleChoice(int index) {
    final quiz = widget.questions[index - 1];
    final question = quiz.question;
    final answers = quiz.options;
    final selectedAnswer = _selectedAnswers[index];
    final hasAnswered = selectedAnswer != null;

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                width: 4,
                color: const Color.fromARGB(131, 110, 173, 245),
              ),
            ),
            child: Text(
              '$index. ${question.toUpperCase()}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: darkMode ? Colors.white54 : Colors.black45,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...answers.map(
            (answer) => _answerOption(
              answer,
              isCorrect: answer == quiz.answer,
              isSelected: answer == selectedAnswer,
              showResult: hasAnswered,
              onTap: () {
                setState(() => _selectedAnswers[index] = answer);
              },
            ),
          ),
          if (hasAnswered)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Text(
                'Correct answer: ${quiz.answer}',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          if (index == widget.questions.length) ...[
            const SizedBox(height: 10),
            _buildSectionTitle(
              'Essay section',
              '${widget.questions.length} questions',
            ),
          ],
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildEssay(int index) {
    final quiz = widget.questions[index - 1];
    final question = quiz.essayQuestion;
    final answer = quiz.essayAnswer;

    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          width: 4,
          color: darkMode
              ? const Color.fromARGB(90, 110, 173, 245)
              : const Color.fromARGB(131, 110, 173, 245),
        ),
      ),
      child: ExpansionTile(
        enableFeedback: true,
        expansionAnimationStyle: const AnimationStyle(
          duration: Duration(milliseconds: 300),
        ),
        tilePadding: const EdgeInsets.all(10),
        collapsedTextColor: darkMode ? Colors.white70 : Colors.black54,
        splashColor: const Color.fromARGB(133, 120, 164, 240),
        collapsedIconColor: darkMode ? Colors.white54 : Colors.black38,
        title: Text(
          '$index. ${question.toUpperCase()}',
          style: TextStyle(color: darkMode ? Colors.white60 : Colors.black45),
        ),
        subtitle: Text(
          'Show answer',
          style: TextStyle(
            color: darkMode
                ? Colors.white30
                : const Color.fromARGB(80, 0, 0, 0),
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              answer,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: darkMode ? Colors.white54 : Colors.black45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, String count) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(color: darkMode ? Colors.white54 : Colors.black54),
          ),
          Text(
            count,
            style: TextStyle(color: darkMode ? Colors.white54 : Colors.black45),
          ),
        ],
      ),
    );
  }

  Widget _answerOption(
    String answer, {
    required bool isCorrect,
    required bool isSelected,
    required bool showResult,
    required VoidCallback onTap,
  }) {
    final resultColor = showResult
        ? isCorrect
              ? Colors.green
              : isSelected
              ? Colors.red
              : null
        : null;

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 5, 20, 5),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: resultColor?.withValues(alpha: 0.15),
          border: Border.all(
            width: 2,
            color: resultColor ?? (darkMode ? Colors.white54 : Colors.black26),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            answer,
            style: TextStyle(
              color:
                  resultColor ??
                  (darkMode
                      ? Colors.white54
                      : const Color.fromARGB(155, 0, 0, 0)),
            ),
          ),
        ),
      ),
    );
  }
}
