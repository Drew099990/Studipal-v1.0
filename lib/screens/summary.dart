import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';

class Summerizer extends StatefulWidget {
  const Summerizer({super.key, this.summary});

  final String? summary;

  @override
  State<Summerizer> createState() => _EssayState();
}

class _EssayState extends State<Summerizer> {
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
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.arrow_back,
                            color: darkMode ? Colors.white70 : Colors.black45,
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
                              color: darkMode ? Colors.white54 : Colors.black45,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  " Summary",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: darkMode ? Colors.white30 : Colors.black26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Divider(),
                SizedBox(height: 10),
                Expanded(
                  child: widget.summary == null
                      ? const Center(child: Text('No summary available.'))
                      : SelectionArea(
                          child: ListView(
                            padding: const EdgeInsets.all(16),
                            children: [
                              Text(
                                widget.summary!,
                                style: TextStyle(
                                  fontSize: 16,
                                  height: 1.5,
                                  color: darkMode
                                      ? Colors.white70
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
