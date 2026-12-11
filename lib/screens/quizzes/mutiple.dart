import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/document_actions.dart';

class Multiple extends StatefulWidget {
  const Multiple({super.key, required this.questions});

  final List<QuizData> questions;
  @override
  State<Multiple> createState() => _MultipleState();
}

int count = 0;

class _MultipleState extends State<Multiple> {
  bool darkMode = true;
  bool uploaded = false;

  @override
  void initState() {
    super.initState();

    final themeBox = Hive.box("theme");

    if (themeBox.isEmpty) {
      themeBox.put("dark", darkMode);
    }

    darkMode = themeBox.get("dark", defaultValue: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: darkMode ? const Color.fromARGB(146, 6, 25, 61) : Colors.white,

        child: SafeArea(
          child: Container(
            color: darkMode
                ? const Color.fromARGB(184, 5, 10, 27)
                : Colors.white,
            child: ListView.builder(
              itemCount: 21,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildHeader(context);
                }
                return _buildQuestion(index);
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
                color: darkMode
                    ? Colors.white24
                    : const Color.fromARGB(66, 91, 162, 209),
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
          ' MULTIPLE CHOICE QUESTIONS',
          style: TextStyle(
            color: darkMode ? Colors.white30 : Colors.black26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Divider(),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Score : 20',
                style: TextStyle(
                  color: darkMode ? Colors.white54 : Colors.black45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuestion(int index) {
    final quiz = widget.questions[index - 1];
    final questionNumber = index;
    final answers = quiz.options;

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
              '$questionNumber. ${quiz.question}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: darkMode ? Colors.white54 : Colors.black45,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...answers.map((answer) => answerOption(answer, darkMode)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

Widget answerOption(String answer, bool darkMode) {
  return Container(
    margin: EdgeInsets.all(20),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      border: Border.all(
        width: 2,
        color: darkMode ? Colors.white54 : Colors.black26,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          answer,
          style: TextStyle(
            color: darkMode
                ? Colors.white54
                : const Color.fromARGB(155, 0, 0, 0),
          ),
        ),
      ],
    ),
  );
}
