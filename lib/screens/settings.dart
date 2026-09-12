import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Settings extends StatefulWidget {
  Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

bool darkMode = false;
bool premium = false;
bool rate = false;
bool support = false;
bool apps = false;

class _SettingsState extends State<Settings> {
  late Box themeBox;

  @override
  void initState() {
    super.initState();

    themeBox = Hive.box("theme");

    // First run: seed the box with a default value.
    if (themeBox.isEmpty) {
      themeBox.put("dark", darkMode);
    }

    // Load the saved value into the in-memory flag used by the UI.
    darkMode = themeBox.get("dark", defaultValue: false);
  }

  void _setDarkMode(bool value) {
    setState(() {
      darkMode = value;
    });
    // Persist the choice so it's still set next time the app opens.
    themeBox.put("dark", value);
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
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              actions: [
                                InkWell(child: Text("Confirm")),
                                SizedBox(width: 5),
                                InkWell(
                                  onTap: () => Navigator.pop(context),
                                  child: Text(
                                    "Cancel",
                                    style: TextStyle(color: Colors.black38),
                                  ),
                                ),
                              ],
                              content: Container(
                                height: 50,
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Center(
                                        child: Text(
                                          "You are about to Logout. ",
                                          style: TextStyle(
                                            fontStyle: FontStyle.italic,
                                            fontSize: 17,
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
                        child: Icon(
                          Icons.logout_outlined,
                          color: darkMode ? Colors.white70 : Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "SETTINGS",
                  style: TextStyle(
                    fontSize: 15,
                    color: darkMode ? Colors.white70 : Colors.black45,
                    fontWeight: FontWeight(700),
                  ),
                ),
              ),
              Divider(
                height: 10,
                thickness: 2,
                color: darkMode ? Colors.white10 : Colors.black45,
              ),
              Card(Icons.colorize_outlined, "Theme", darkMode, (value) {
                _setDarkMode(value);
              }),
              Card(
                Icons.workspace_premium_outlined,
                "Upgade To Premium",
                premium,
                (value) {
                  setState(() {
                    premium = value;
                  });

                  if (value) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        content: Container(
                          height: 400,
                          child: Column(children: [Text("Upgrade to Premium")]),
                        ),
                      ),
                    );
                  }

                  setState(() {
                    premium = false;
                  });
                },
              ),
              Card(Icons.star_border_outlined, "Rate Us", rate, (value) {
                setState(() {
                  rate = value;
                });
              }),
              Card(
                Icons.app_registration_outlined,
                "Check Out Similar Apps",
                apps,
                (value) {
                  setState(() {
                    apps = value;
                  });
                },
              ),
              Card(Icons.face_6_outlined, "Support Us?", support, (value) {
                setState(() {
                  support = value;
                });
              }),

              SizedBox(height: 30),
              Center(
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: DashedBorder(
                      color: darkMode ? Colors.white10 : Colors.black12,
                      width: 3,
                      dashLength: 8,
                      dashGap: 4,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Powered By Sleepy Panda",
                        style: TextStyle(
                          color: darkMode ? Colors.white30 : Colors.black38,
                        ),
                      ),
                      Icon(
                        Icons.touch_app_outlined,
                        color: darkMode ? Colors.white30 : Colors.black38,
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

Widget Card(IconData icon, String Title, bool active, ValueChanged func) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: darkMode ? Colors.white24 : Colors.black38,
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(width: 10),
              Icon(icon, color: darkMode ? Colors.white70 : Colors.black45),
              SizedBox(width: 10),
              Text(
                Title,
                style: TextStyle(
                  fontWeight: FontWeight(500),
                  color: darkMode ? Colors.white70 : Colors.black54,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Switch(
                  activeColor: Colors.white,
                  activeThumbColor: Colors.black12,
                  value: active,
                  onChanged: func,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
