import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';

class Flash extends StatefulWidget {
  Flash({super.key});

  @override
  State<Flash> createState() => _FlashState();
}

class _FlashState extends State<Flash> {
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

  bool show = false;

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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          " FLASH CARDS",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: darkMode ? Colors.white30 : Colors.black26,
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Question 1/10",
                              style: TextStyle(
                                color: darkMode
                                    ? Colors.white38
                                    : Colors.black45,
                              ),
                            ),
                            Text(
                              "Score : 10",
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: darkMode
                                    ? Colors.white54
                                    : Colors.black45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    InkWell(
                      onTap: () {
                        setState(() {
                          show = !show;
                        });
                      },
                      child: Column(
                        children: [
                          show
                              ? Container(
                                  margin: EdgeInsets.all(10),
                                  padding: EdgeInsets.all(15),
                                  height:
                                      MediaQuery.of(context).size.height * 0.6,
                                  width:
                                      MediaQuery.of(context).size.width * 0.95,
                                  decoration: BoxDecoration(
                                    color: darkMode
                                        ? Colors.white54
                                        : Colors.white,

                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      width: 4,
                                      color: const Color.fromARGB(
                                        166,
                                        164,
                                        200,
                                        230,
                                      ),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "to find Inner peace ".toUpperCase(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black45,
                                      ),
                                    ),
                                  ),
                                )
                              : Container(
                                  margin: EdgeInsets.all(10),
                                  padding: EdgeInsets.all(15),
                                  height:
                                      MediaQuery.of(context).size.height * 0.6,
                                  width:
                                      MediaQuery.of(context).size.width * 0.95,
                                  decoration: BoxDecoration(
                                    color: darkMode
                                        ? const Color.fromARGB(
                                            162,
                                            164,
                                            200,
                                            230,
                                          )
                                        : const Color.fromARGB(
                                            111,
                                            164,
                                            200,
                                            230,
                                          ),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      width: 4,
                                      color: const Color.fromARGB(
                                        131,
                                        110,
                                        173,
                                        245,
                                      ),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "what is true purpose ?".toUpperCase(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: darkMode
                                            ? Colors.white60
                                            : Colors.black45,
                                      ),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            padding: EdgeInsets.fromLTRB(25, 8, 25, 8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 2,
                                color: darkMode
                                    ? const Color.fromARGB(90, 110, 173, 245)
                                    : const Color.fromARGB(131, 110, 173, 245),
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "<< Prev",
                              style: TextStyle(
                                color: darkMode
                                    ? Colors.white54
                                    : Colors.black54,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.fromLTRB(25, 8, 25, 8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 2,
                                color: darkMode
                                    ? const Color.fromARGB(90, 110, 173, 245)
                                    : const Color.fromARGB(131, 110, 173, 245),
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "Next >>",
                              style: TextStyle(
                                color: darkMode
                                    ? Colors.white54
                                    : Colors.black54,
                              ),
                            ),
                          ),
                        ],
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
