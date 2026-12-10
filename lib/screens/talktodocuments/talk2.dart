import "package:flutter/material.dart";
import 'package:file_picker/file_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:studipal/screens/talktodocuments/document_viewer.dart';

class Talk2 extends StatefulWidget {
  Talk2({super.key});

  @override
  State<Talk2> createState() => _EssayState();
}

class _EssayState extends State<Talk2> {
  bool darkMode = false;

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
                Padding(
                  padding: const EdgeInsets.fromLTRB(9, 2, 9, 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        " Talk To Document",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: darkMode ? Colors.white30 : Colors.black26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          if (true) {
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
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 2, color: Colors.black38),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Row(
                              spacing: 4,
                              children: [
                                Text(
                                  "Ask AI",
                                  style: TextStyle(color: Colors.black54),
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
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Select a PDF document',
                                style: TextStyle(fontSize: 16),
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    38,
                                    24,
                                    86,
                                    168,
                                  ),
                                  foregroundColor: const Color.fromARGB(
                                    215,
                                    15,
                                    46,
                                    90,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: _pickFile,
                                icon: const Icon(Icons.folder_open_outlined),
                                label: const Text(
                                  'Select File',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color.fromARGB(137, 22, 58, 112),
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
