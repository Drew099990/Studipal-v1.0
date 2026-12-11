import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/quizzes/combined.dart';
import 'package:studipal/screens/quizzes/flash.dart';
import 'package:studipal/screens/summary.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/talktodocuments/talk2.dart';
import 'package:studipal/screens/document_actions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: Colors.white,
                            title: SizedBox(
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
                                      child: SizedBox(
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
                              child: SizedBox(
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
                              color: darkMode ? Colors.white70 : Colors.black54,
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
                            content: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.6,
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
                                  redirect(
                                    "Talk To Document",
                                    Icons.smart_toy_outlined,
                                    context,
                                    Talk2(),
                                  ),
                                  redirect(
                                    "Summerize Document",
                                    Icons.short_text_outlined,
                                    context,
                                    const SizedBox(),
                                    onTap: () => _runDocumentAction(
                                      DocumentAction.summary,
                                      (result) =>
                                          Summerizer(summary: result as String),
                                    ),
                                  ),
                                  redirect(
                                    "Create Quiz",
                                    Icons.abc_outlined,
                                    context,
                                    const SizedBox(),
                                    onTap: () => _runDocumentAction(
                                      DocumentAction.combined,
                                      (result) => Combined(
                                        questions: (result as List)
                                            .cast<QuizData>(),
                                      ),
                                    ),
                                  ),
                                  redirect(
                                    "Create FlashCards",
                                    Icons.gamepad_outlined,
                                    context,
                                    const SizedBox(),
                                    onTap: () => _runDocumentAction(
                                      DocumentAction.flashCards,
                                      (result) => Flash(
                                        cards: (result as List)
                                            .cast<FlashCardData>(),
                                      ),
                                    ),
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
                        width: 170,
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
                            Expanded(
                              child: Text(
                                "Select Options",
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black38,
                                ),
                              ),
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
    );
  }

  Future<void> _runDocumentAction(
    DocumentAction action,
    Widget Function(Object result) buildPage,
  ) async {
    Navigator.of(context).pop();
    final file = await pickDocument();
    if (!mounted || file == null) {
      return;
    }

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(
              color: darkMode
                  ? Colors.black54
                  : const Color.fromARGB(141, 68, 137, 255),
            ),
            const SizedBox(width: 20),
            const Expanded(child: Text('Creating from your document...')),
          ],
        ),
      ),
    );

    try {
      final result = await generateDocumentAction(
        file,
        action,
        questionCount: action == DocumentAction.combined ? 50 : 20,
      );
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      await Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => buildPage(result)));
    } catch (error) {
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to create content: $error')),
      );
    }
  }
}

Widget redirect(
  String title,
  IconData icon,
  BuildContext context,
  Widget location, {
  VoidCallback? onTap,
}) {
  return InkWell(
    splashColor: const Color.fromARGB(255, 197, 219, 236),
    onTap:
        onTap ??
        () =>
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => location)),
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
            title,
            style: TextStyle(color: const Color.fromARGB(155, 0, 0, 0)),
          ),
          Icon(icon, color: Colors.black38),
        ],
      ),
    ),
  );
}
