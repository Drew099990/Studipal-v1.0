import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';

class Combined extends StatefulWidget {
  Combined({super.key});

  @override
  State<Combined> createState() => _CombinedState();
}

class _CombinedState extends State<Combined> {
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
            color: darkMode
                ? const Color.fromARGB(184, 5, 10, 27)
                : Colors.white,

            child: ListView(
              children: [
                Column(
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
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.arrow_back,
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black45,
                              ),
                            ),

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
                          ],
                        ),
                      ),
                    ),
                    Text(
                      " COMBINED QUESTIONS",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: darkMode ? Colors.white30 : Colors.black26,
                      ),
                    ),
                    Divider(),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            " Multiple Choice section",
                            style: TextStyle(
                              color: darkMode ? Colors.white54 : Colors.black54,
                            ),
                          ),
                          Text(
                            "Score: 10",
                            style: TextStyle(
                              color: darkMode ? Colors.white54 : Colors.black45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(15),
                      height: MediaQuery.of(context).size.height * 0.2,
                      width: MediaQuery.of(context).size.width * 0.95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          width: 4,
                          color: const Color.fromARGB(131, 110, 173, 245),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "what is true purpose ?".toUpperCase(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: darkMode ? Colors.white54 : Colors.black45,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),
                    Answers("inner peace and traquility", darkMode),
                    Answers("inner peace and traquility", darkMode),
                    Answers("inner peace and traquility", darkMode),
                    Answers("inner peace and traquility", darkMode),

                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            " Essay section",
                            style: TextStyle(
                              color: darkMode ? Colors.white54 : Colors.black54,
                            ),
                          ),
                          Text("Score: 10"),
                        ],
                      ),
                    ),

                    Container(
                      margin: EdgeInsets.all(10),
                      width: MediaQuery.of(context).size.width * 0.95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          width: 4,
                          color: darkMode
                              ? const Color.fromARGB(90, 110, 173, 245)
                              : const Color.fromARGB(131, 110, 173, 245),
                        ),
                      ),
                      child: Center(
                        child: ExpansionTile(
                          enableFeedback: true,
                          expansionAnimationStyle: AnimationStyle(
                            duration: Duration(milliseconds: 300),
                          ),
                          tilePadding: EdgeInsets.all(10),
                          collapsedTextColor: darkMode
                              ? Colors.white70
                              : Colors.black54,

                          splashColor: const Color.fromARGB(133, 120, 164, 240),
                          collapsedIconColor: darkMode
                              ? Colors.white54
                              : Colors.black38,

                          title: Text(
                            "what is true purpose ?".toUpperCase(),
                            style: TextStyle(
                              color: darkMode ? Colors.white60 : Colors.black45,
                            ),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "i am a possible answer for the question that heps demostrate the loo and feel",
                                style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  color: darkMode
                                      ? Colors.white54
                                      : Colors.black45,
                                ),
                              ),
                            ),
                          ],
                          subtitle: Text(
                            "show answer",
                            style: TextStyle(
                              color: darkMode
                                  ? Colors.white30
                                  : const Color.fromARGB(80, 0, 0, 0),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget Answers(String Answer, bool darkMode) {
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
          Answer,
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
