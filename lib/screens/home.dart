import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/quiz.dart';
import 'package:studipal/screens/quizzes/combined.dart';
import 'package:studipal/screens/quizzes/flash.dart';
import 'package:studipal/screens/summary.dart';
import 'package:studipal/screens/search.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/talktodocuments/talk2.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _search = false;
  bool darkMode = false;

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
      child: Scaffold(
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
                      InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              backgroundColor: Colors.white,
                              title: Container(
                                height: 90,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () => Navigator.pop(context),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.cancel_outlined,
                                          color: const Color.fromARGB(
                                            97,
                                            6,
                                            19,
                                            43,
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Expanded(
                                      child: TextField(
                                        onEditingComplete: () {
                                          print("hi");
                                        },
                                        autocorrect: true,

                                        decoration: InputDecoration(
                                          suffixIcon: Icon(Icons.search),
                                          isDense: true,
                                          hint: Text(
                                            "search...",
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.black38,
                                            ),
                                          ),
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              content: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: const Color.fromARGB(
                                      175,
                                      116,
                                      151,
                                      212,
                                    ),
                                  ),
                                ),
                                height: 300,
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Center(
                                        child: Container(
                                          height: 100,
                                          child: Column(
                                            children: [
                                              Icon(
                                                Icons.file_upload,
                                                color: Colors.black26,
                                              ),
                                              Text(
                                                "previous uploads. ",
                                                style: TextStyle(
                                                  color: Colors.black45,
                                                ),
                                              ),
                                              Text(
                                                "will be shown here",
                                                style: TextStyle(
                                                  color: Colors.black45,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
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
                                      color: const Color.fromARGB(
                                        160,
                                        33,
                                        149,
                                        243,
                                      ),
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
                                          : Colors.black54,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.menu_book_rounded,
                                    color: darkMode
                                        ? Colors.white70
                                        : Colors.black54,
                                    size: 22,
                                  ),
                                ],
                              ),

                              const SizedBox(width: 20),

                              Expanded(
                                child: Container(
                                  height: 40,
                                  child: TextField(
                                    enabled: false,
                                    decoration: InputDecoration(
                                      hint: Text(
                                        "Search...",
                                        style: TextStyle(
                                          color: darkMode
                                              ? Colors.white70
                                              : const Color.fromARGB(
                                                  153,
                                                  0,
                                                  0,
                                                  0,
                                                ),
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

                              const SizedBox(width: 20),

                              Icon(
                                Icons.search,
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 70),
                      Text(
                        "Select Pdf or Word Document ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight(400),
                          color: darkMode
                              ? Colors.white70
                              : const Color.fromARGB(166, 0, 0, 0),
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
                          color: darkMode ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      SizedBox(height: 30),
                      Text(
                        "Studipal your all in one study tool ",
                        style: TextStyle(
                          color: darkMode ? Colors.white30 : Colors.black38,
                        ),
                      ),
                      SizedBox(height: 50),

                      InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              backgroundColor: darkMode
                                  ? const Color.fromARGB(209, 173, 218, 240)
                                  : const Color.fromARGB(249, 238, 243, 245),
                              content: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.6,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Choose Option",
                                      style: TextStyle(
                                        fontSize: 22,
                                        color: darkMode
                                            ? Colors.black54
                                            : const Color.fromARGB(
                                                200,
                                                83,
                                                154,
                                                212,
                                              ),
                                      ),
                                    ),
                                    SizedBox(height: 15),
                                    Redirect(
                                      "Talk To Document",
                                      Icons.smart_toy_outlined,
                                      context,
                                      Talk2(),
                                    ),
                                    Redirect(
                                      "Summerize Document",
                                      Icons.short_text_outlined,
                                      context,
                                      Summerizer(),
                                    ),
                                    Redirect(
                                      "Create Quiz",
                                      Icons.abc_outlined,
                                      context,
                                      Combined(),
                                    ),
                                    Redirect(
                                      "Create FlashCards",
                                      Icons.gamepad_outlined,
                                      context,
                                      Flash(),
                                    ),
                                    SizedBox(height: 30),
                                    Icon(
                                      Icons.menu_book_outlined,
                                      color: Colors.black26,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget Redirect(
  String Title,
  IconData icon,
  BuildContext context,
  Widget location,
) {
  return InkWell(
    splashColor: const Color.fromARGB(255, 197, 219, 236),
    onTap: () =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => location)),
    child: Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Colors.black38),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            Title,
            style: TextStyle(color: const Color.fromARGB(155, 0, 0, 0)),
          ),
          Icon(icon, color: Colors.black38),
        ],
      ),
    ),
  );
}
