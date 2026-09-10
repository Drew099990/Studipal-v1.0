import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/quizzes/combined.dart';
import 'package:studipal/screens/quizzes/essay.dart';
import 'package:studipal/screens/quizzes/flash.dart';
import 'package:studipal/screens/quizzes/mutiple.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _TalkState();
}

class _TalkState extends State<Quiz> {
  bool darkMode = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: darkMode ? const Color.fromARGB(146, 61, 46, 6) : Colors.white,

      child: SafeArea(
        child: Container(
          color: darkMode ? const Color.fromARGB(185, 0, 0, 0) : Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Opacity(
                opacity: 0.8,
                child: Container(
                  margin: EdgeInsets.all(10),

                  padding: EdgeInsets.all(10),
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
                          Text(
                            "Studi",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight(900),
                            ),
                          ),
                          Text(
                            "Pal",
                            style: TextStyle(
                              fontWeight: FontWeight(900),
                              color: darkMode ? Colors.white70 : Colors.black45,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.menu_book_rounded,
                            color: darkMode ? Colors.white70 : Colors.black45,
                          ),
                        ],
                      ),
                      Icon(
                        Icons.smart_toy_outlined,
                        color: darkMode ? Colors.white70 : Colors.black45,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: MediaQuery.of(context).size.height * 0.70,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Revision ToolKit",
                      style: TextStyle(
                        fontSize: 25,
                        color: Colors.black38,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 20),
                    Quizet("Multiple Choice", Icons.abc_outlined, darkMode, () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (_) => Multiple()));
                    }),
                    Quizet("Essay Type", Icons.list_alt_outlined, darkMode, () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (_) => Essay()));
                    }),
                    Quizet("Combined", Icons.pages_outlined, darkMode, () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (_) => Combined()));
                    }),
                    Quizet("Flash Cards", Icons.gamepad_outlined, darkMode, () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (_) => Flash()));
                    }),
                    SizedBox(height: 50),
                    Center(
                      child: Column(
                        children: [
                          Text(
                            "test you knowlegde, ",
                            style: TextStyle(color: Colors.black26),
                          ),
                          Text(
                            "from short term to long term memory",
                            style: TextStyle(color: Colors.black26),
                          ),
                          Text(
                            "one question at a time",
                            style: TextStyle(color: Colors.black26),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget Quizet(
  String Title,
  IconData icon,
  bool darkMode,
  GestureTapCallback page,
) {
  return InkWell(
    onTap: page,
    child: Container(
      width: 250,
      height: 50,
      margin: EdgeInsets.all(15),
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
            Title,
            style: TextStyle(
              fontSize: 18,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
              color: const Color.fromARGB(96, 17, 36, 88),
            ),
          ),
          SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: Colors.black26),
            ),
            child: Icon(icon, color: Colors.black26),
          ),
        ],
      ),
    ),
  );
}
