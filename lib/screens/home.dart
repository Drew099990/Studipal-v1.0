import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _search = false;
  bool darkMode = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        body: Container(
          color: darkMode ? const Color.fromARGB(146, 61, 46, 6) : Colors.white,

          child: SafeArea(
            child: Container(
              color: darkMode
                  ? const Color.fromARGB(185, 0, 0, 0)
                  : Colors.white,
              child: ListView(
                children: [
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(10),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 3,
                            color: darkMode ? Colors.white30 : Colors.black26,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            // Logo
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Studi",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  "Pal",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                    color: darkMode
                                        ? Colors.white70
                                        : Colors.black45,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(
                                  Icons.menu_book_rounded,
                                  color: darkMode
                                      ? Colors.white70
                                      : Colors.black45,
                                  size: 22,
                                ),
                              ],
                            ),

                            const SizedBox(width: 20),

                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  _search = true;

                                  if (_search) {
                                    showAboutDialog(context) {
                                      return Dialog();
                                    }
                                  }
                                },
                                child: Container(
                                  height: 40,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hint: Text(
                                        "Search...",
                                        style: TextStyle(
                                          color: darkMode
                                              ? Colors.white70
                                              : Colors.black26,
                                        ),
                                      ),

                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 10,
                                      ),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 20),

                            Icon(
                              Icons.search,
                              color: darkMode ? Colors.white70 : Colors.black45,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 70),
                      Text(
                        "Select Pdf or Word Document ",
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
                            color: const Color.fromARGB(118, 81, 116, 139),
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
                                fontWeight: FontWeight.w500,
                                color: const Color.fromARGB(122, 17, 36, 88),
                              ),
                            ),
                            Icon(
                              Icons.folder_open_outlined,
                              color: Colors.black38,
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
      ),
    );
  }
}
