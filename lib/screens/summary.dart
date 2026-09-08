import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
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
                        Icons.refresh_outlined,
                        color: darkMode ? Colors.white70 : Colors.black45,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Column(
                    children: [
                      SizedBox(height: 80),
                      Text(
                        "Select Pdf or Word Document To Summarize ",
                        style: TextStyle(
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
                      SizedBox(height: 30),
                      Text(
                        "Studipal your all in one study tool ",
                        style: TextStyle(
                          color: darkMode ? Colors.white30 : Colors.black26,
                        ),
                      ),
                      SizedBox(height: 50),

                      Container(
                        padding: EdgeInsets.fromLTRB(30, 10, 30, 10),
                        width: 165,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 2,
                            color: const Color.fromARGB(160, 81, 116, 139),
                          ),
                          borderRadius: BorderRadius.circular(8),
                          color: darkMode
                              ? const Color.fromARGB(179, 164, 200, 230)
                              : const Color.fromARGB(255, 164, 200, 230),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "Select File",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                              ),
                            ),
                            Icon(
                              Icons.folder_open_outlined,
                              color: Colors.black45,
                            ),
                          ],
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
    );
  }
}
