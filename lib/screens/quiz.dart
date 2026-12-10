import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/quizzes/combined.dart';
import 'package:studipal/screens/quizzes/essay.dart';
import 'package:studipal/screens/quizzes/flash.dart';
import 'package:studipal/screens/quizzes/mutiple.dart';
import 'package:studipal/screens/Alarm.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  @override
  State<Quiz> createState() => _TalkState();
}

class _TalkState extends State<Quiz> {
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
    return Container(
      color: darkMode ? const Color.fromARGB(146, 6, 25, 61) : Colors.white,

      child: SafeArea(
        child: ListView(
          children: [
            Container(
              color: darkMode
                  ? const Color.fromARGB(184, 5, 10, 27)
                  : Colors.white,
              height: MediaQuery.of(context).size.height,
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
                                  color: darkMode
                                      ? Colors.white70
                                      : Colors.black45,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.menu_book_rounded,
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black45,
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Row(
                              spacing: 4,
                              children: [
                                Text("Refresh"),
                                Icon(
                                  Icons.refresh_outlined,
                                  color: darkMode
                                      ? Colors.white70
                                      : Colors.black45,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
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
                            fontSize: 29,
                            color: darkMode ? Colors.white70 : Colors.black54,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(height: 0),
                        uploaded
                            ? ShowQuiz(context, darkMode)
                            : upload(darkMode),
                        SizedBox(height: 20),
                        Center(
                          child: Column(
                            children: [
                              Text(
                                "test you knowlegde, ",
                                style: TextStyle(
                                  color: darkMode
                                      ? Colors.white38
                                      : Colors.black38,
                                ),
                              ),
                              Text(
                                "from short term to long term memory",
                                style: TextStyle(
                                  color: darkMode
                                      ? Colors.white38
                                      : Colors.black38,
                                ),
                              ),
                              Text(
                                "one question at a time",
                                style: TextStyle(
                                  color: darkMode
                                      ? Colors.white38
                                      : Colors.black38,
                                ),
                              ),
                              uploaded
                                  ? SizedBox()
                                  : InkWell(
                                      onTap: () {
                                        setState(() {
                                          uploaded = !uploaded;
                                        });
                                      },
                                      child: Container(
                                        margin: EdgeInsets.all(30),
                                        padding: EdgeInsets.fromLTRB(
                                          30,
                                          10,
                                          30,
                                          10,
                                        ),
                                        width: 165,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 2,
                                            color: const Color.fromARGB(
                                              118,
                                              81,
                                              116,
                                              139,
                                            ),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          color: darkMode
                                              ? const Color.fromARGB(
                                                  179,
                                                  164,
                                                  200,
                                                  230,
                                                )
                                              : const Color.fromARGB(
                                                  255,
                                                  164,
                                                  200,
                                                  230,
                                                ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              "Select File",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black38,
                                              ),
                                            ),
                                            Icon(
                                              Icons.folder_open_outlined,
                                              color: Colors.black38,
                                            ),
                                          ],
                                        ),
                                      ),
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
          ],
        ),
      ),
    );
  }
}

Widget upload(bool darkMode) {
  return Column(
    children: [
      Text(
        "Select Pdf or Word Document ",
        style: TextStyle(
          fontSize: 15,
          color: darkMode ? Colors.white70 : Colors.black45,
        ),
      ),
      SizedBox(height: 30),
      Container(
        padding: EdgeInsets.all(100),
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

Widget ShowQuiz(BuildContext context, bool darkMode) {
  return Column(
    children: [
      SizedBox(height: 15),
      Quizet("Multiple Choice", Icons.abc_outlined, darkMode, () {
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => Multiple()));
      }),
      Quizet("Essay Type", Icons.list_alt_outlined, darkMode, () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => Essay()));
      }),
      Quizet("Combined", Icons.pages_outlined, darkMode, () {
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => Combined()));
      }),
      Quizet("Flash Cards", Icons.gamepad_outlined, darkMode, () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => Flash()));
      }),
      Quizet("Break Timer", Icons.alarm_add_outlined, darkMode, () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => Alarm()));
      }),
    ],
  );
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
              color: Colors.black38,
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
