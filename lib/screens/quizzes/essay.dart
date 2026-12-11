import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/document_actions.dart';

class Essay extends StatefulWidget {
  const Essay({super.key, required this.questions});

  final List<QuizData> questions;

  @override
  State<Essay> createState() => _EssayState();
}

class _EssayState extends State<Essay> {
  bool darkMode = false;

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
            color: darkMode ? const Color.fromARGB(185, 0, 0, 0) : Colors.white,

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
                      color: darkMode ? Colors.white54 : Colors.black45,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Text(
          ' ESSAY',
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
          '$index. ${quiz.essayQuestion}',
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
              quiz.essayAnswer,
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
}
