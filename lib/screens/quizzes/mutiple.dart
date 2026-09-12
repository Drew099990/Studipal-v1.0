import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';

class Multiple extends StatefulWidget {
  Multiple({super.key});
  State<Multiple> createState() => _MultipleState();
}

int count = 0;

class _MultipleState extends State<Multiple> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                  ],
                ),
              ),
            ),
            Text(
              " MULTIPLE CHOICE QUESTIONS",
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.black26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Divider(),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text("Score : 10", textAlign: TextAlign.right)],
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
                    color: Colors.black45,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
            Answers("inner peace and traquility"),
            Answers("inner peace and traquility"),
            Answers("inner peace and traquility"),
            Answers("inner peace and traquility"),
          ],
        ),
      ),
    );
  }
}

Widget Answers(String Answer) {
  return Container(
    margin: EdgeInsets.all(20),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      border: Border.all(width: 2, color: Colors.black26),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Text(Answer)],
    ),
  );
}
