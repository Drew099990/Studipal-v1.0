import 'package:dashed_border/dashed_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/talktodocuments/document_viewer.dart';

class Talk extends StatefulWidget {
  const Talk({super.key});

  @override
  State<Talk> createState() => _TalkState();
}

class _TalkState extends State<Talk> {
  bool darkMode = false;
  bool show = true;
  bool uploaded = false;
  PlatformFile? selectedFile;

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
  void dispose() {
    show = false;

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: darkMode ? const Color.fromARGB(146, 6, 25, 61) : Colors.white,

      child: SafeArea(
        child: Container(
          color: darkMode ? const Color.fromARGB(184, 5, 10, 27) : Colors.white,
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
                      InkWell(
                        onTap: () {
                          if (show) {
                            showModalBottomSheet(
                              context: context,
                              isDismissible: true,
                              isScrollControlled: true,
                              useSafeArea: true,
                              builder: (_) => Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.7,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.smart_toy_outlined,
                                          color: const Color.fromARGB(
                                            188,
                                            14,
                                            52,
                                            102,
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          "Helper Bot ",
                                          style: TextStyle(
                                            fontWeight: FontWeight(700),
                                            color: const Color.fromARGB(
                                              96,
                                              24,
                                              87,
                                              168,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Divider(thickness: 2),
                                    Expanded(
                                      child: ListView(
                                        shrinkWrap: true,
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10),
                                            padding: EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                width: 2,
                                                color: const Color.fromARGB(
                                                  29,
                                                  24,
                                                  86,
                                                  168,
                                                ),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Icon(Icons.smart_toy_outlined),
                                                Text(
                                                  "Hello there, what would you like to know about the document?",
                                                  style: TextStyle(
                                                    color: const Color.fromARGB(
                                                      188,
                                                      0,
                                                      0,
                                                      0,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 10),
                                            padding: EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                width: 2,
                                                color: const Color.fromARGB(
                                                  29,
                                                  24,
                                                  86,
                                                  168,
                                                ),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Icon(Icons.face_5_outlined),
                                                Text(
                                                  "what is murphys law?",
                                                  style: TextStyle(
                                                    color: Colors.black45,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.of(context).size.width,

                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Container(
                                            width:
                                                MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.85,
                                            child: TextField(
                                              decoration: InputDecoration(
                                                hint: Text(
                                                  "Ask About Your Document...",
                                                  style: TextStyle(
                                                    color: darkMode
                                                        ? Colors.white70
                                                        : Colors.black26,
                                                  ),
                                                ),
                                                border: OutlineInputBorder(),
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                      horizontal: 20,
                                                      vertical: 10,
                                                    ),
                                                isDense: true,
                                              ),
                                            ),
                                          ),

                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(5),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                    38,
                                                    24,
                                                    86,
                                                    168,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  border: Border.all(
                                                    width: 2,
                                                    color: Colors.black26,
                                                  ),
                                                ),
                                                child: Icon(
                                                  Icons.smart_toy_outlined,
                                                  color: const Color.fromARGB(
                                                    215,
                                                    15,
                                                    46,
                                                    90,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 60),
                                  ],
                                ),
                              ),
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: Row(
                            spacing: 5,
                            children: [
                              Text(
                                "Ask AI",
                                style: TextStyle(
                                  color: darkMode
                                      ? Colors.white70
                                      : Colors.black87,
                                ),
                              ),
                              Icon(
                                Icons.smart_toy_outlined,
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black45,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              uploaded
                  ? Expanded(
                      child: DocumentViewer(
                        file: selectedFile!,
                        darkMode: darkMode,
                        onSelectAnother: _pickFile,
                      ),
                    )
                  : Expanded(
                      child: Center(
                        child: Column(
                          children: [
                            SizedBox(height: 80),
                            Text(
                              "Select Pdf or Word Document To Talk To",
                              style: TextStyle(
                                fontSize: 16,

                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black54,
                              ),
                            ),
                            SizedBox(height: 30),
                            Container(
                              padding: EdgeInsets.all(100),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: DashedBorder(
                                  color: darkMode
                                      ? Colors.white30
                                      : Colors.black26,
                                  width: 3,
                                  dashLength: 8,
                                  dashGap: 4,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: Icon(
                                Icons.add,
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black45,
                              ),
                            ),
                            SizedBox(height: 30),
                            Text(
                              "Studipal your all in one study tool ",
                              style: TextStyle(
                                fontWeight: FontWeight(400),
                                color: darkMode
                                    ? Colors.white30
                                    : Colors.black38,
                              ),
                            ),
                            SizedBox(height: 50),

                            InkWell(
                              onTap: _pickFile,
                              child: Container(
                                padding: EdgeInsets.fromLTRB(30, 10, 30, 10),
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
                                  borderRadius: BorderRadius.circular(8),
                                  color: darkMode
                                      ? const Color.fromARGB(179, 164, 200, 230)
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
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (!mounted || result.isEmpty) {
      return;
    }

    setState(() {
      selectedFile = result.first;
      uploaded = true;
    });
  }
}
