import "package:flutter/material.dart";
import 'package:hive_flutter/hive_flutter.dart';

class Essay extends StatelessWidget {
  Essay({super.key});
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
              " ESSAY",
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
              width: MediaQuery.of(context).size.width * 0.95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  width: 4,
                  color: const Color.fromARGB(131, 110, 173, 245),
                ),
              ),
              child: Center(
                child: ExpansionTile(
                  enableFeedback: true,
                  expansionAnimationStyle: AnimationStyle(
                    duration: Duration(milliseconds: 300),
                  ),
                  tilePadding: EdgeInsets.all(10),
                  collapsedTextColor: Colors.black54,
                  splashColor: const Color.fromARGB(133, 120, 164, 240),
                  collapsedIconColor: Colors.black38,
                  title: Text("what is true purpose ?".toUpperCase()),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "i am a possible answer for the question that heps demostrate the loo and feel",
                        style: TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ),
                  ],
                  subtitle: Text(
                    "show answer",
                    style: TextStyle(color: const Color.fromARGB(80, 0, 0, 0)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
