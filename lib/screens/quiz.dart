import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/alarm.dart';
import 'package:studipal/screens/document_actions.dart';
import 'package:studipal/screens/quizzes/combined.dart';
import 'package:studipal/screens/quizzes/essay.dart';
import 'package:studipal/screens/quizzes/flash.dart';
import 'package:studipal/screens/quizzes/mutiple.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  bool darkMode = false;
  bool isGenerating = false;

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
    return Container(
      color: darkMode ? const Color.fromARGB(146, 6, 25, 61) : Colors.white,
      child: SafeArea(
        child: ListView(
          children: [
            Container(
              color: darkMode
                  ? const Color.fromARGB(184, 5, 10, 27)
                  : Colors.white,
              constraints: BoxConstraints(
                minHeight: MediaQuery.sizeOf(context).height,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 15),
                  Center(
                    child: Text(
                      !isGenerating ? 'Revision Toolkit' : "",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 29,
                        color: darkMode ? Colors.white70 : Colors.black54,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  if (isGenerating)
                    Padding(
                      padding: const EdgeInsets.all(40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.blueAccent,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Text(
                              'Creating questions from your document...',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    _buildQuizOptions(),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      !isGenerating
                          ? 'Test your knowledge from short-term to long-term memory.'
                          : "",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: darkMode ? Colors.white38 : Colors.black38,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Opacity(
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
            Row(
              children: [
                Text(
                  'Refresh',
                  style: TextStyle(
                    color: darkMode ? Colors.white70 : Colors.black45,
                  ),
                ),
                Icon(
                  Icons.refresh_outlined,
                  color: darkMode ? Colors.white70 : Colors.black45,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizOptions() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 15),
        _quizOption(
          'Multiple Choice',
          Icons.abc_outlined,
          () => _openQuiz(
            DocumentAction.multipleChoice,
            (result) => Multiple(questions: (result as List).cast<QuizData>()),
          ),
        ),
        _quizOption(
          'Essay Type',
          Icons.list_alt_outlined,
          () => _openQuiz(
            DocumentAction.essay,
            (result) => Essay(questions: (result as List).cast<QuizData>()),
          ),
        ),
        _quizOption(
          'Combined',
          Icons.pages_outlined,
          () => _openQuiz(
            DocumentAction.combined,
            (result) => Combined(questions: (result as List).cast<QuizData>()),
          ),
        ),
        _quizOption(
          'Flash Cards',
          Icons.gamepad_outlined,
          () => _openQuiz(
            DocumentAction.flashCards,
            (result) => Flash(cards: (result as List).cast<FlashCardData>()),
          ),
        ),
        _quizOption(
          'Break Timer',
          Icons.alarm_add_outlined,
          () =>
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const Alarm())),
        ),
      ],
    );
  }

  Widget _quizOption(String title, IconData icon, VoidCallback onTap) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 250,
          height: 50,
          margin: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: darkMode
                ? const Color.fromARGB(179, 164, 200, 230)
                : const Color.fromARGB(255, 164, 200, 230),
            border: Border.all(
              width: 2,
              color: const Color.fromARGB(118, 81, 116, 139),
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w500,
                  color: Colors.black38,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 2, color: Colors.black26),
                ),
                child: Icon(icon, color: Colors.black26),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openQuiz(
    DocumentAction action,
    Widget Function(Object result) buildPage,
  ) async {
    final file = await pickDocument();
    if (!mounted || file == null) {
      return;
    }

    setState(() => isGenerating = true);
    try {
      final result = await generateDocumentAction(file, action);
      if (!mounted) {
        return;
      }
      await Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => buildPage(result)));
    } catch (error) {
      if (!mounted) {
        return;
      }
      print(error);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to create questions: try again')),
      );
    } finally {
      if (mounted) {
        setState(() => isGenerating = false);
      }
    }
  }
}

Widget upload(bool darkMode) {
  return Column(
    children: [
      Text(
        'Select PDF or Word Document',
        style: TextStyle(
          fontSize: 15,
          color: darkMode ? Colors.white70 : Colors.black45,
        ),
      ),
      const SizedBox(height: 30),
      Container(
        padding: const EdgeInsets.all(100),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: DashedBorder(
            color: darkMode ? Colors.white30 : Colors.black26,
            width: 3,
            dashLength: 8,
            dashGap: 4,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Icon(
          Icons.add,
          color: darkMode ? Colors.white70 : Colors.black45,
        ),
      ),
    ],
  );
}
