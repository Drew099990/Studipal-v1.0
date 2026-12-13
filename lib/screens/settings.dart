import 'dart:convert';

import 'package:dashed_border/dashed_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart' as launch_url;

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

bool darkMode = false;
bool premium = false;
bool rate = false;
bool support = false;
bool apps = false;
bool showBeta = false;
bool logged = false;
bool register = false;
bool tryLogin = false;
bool _showPass = false;
final _betaController = TextEditingController();

class _SettingsState extends State<Settings> {
  late Box themeBox;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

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
    logged = FirebaseAuth.instance.currentUser != null;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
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
          height: MediaQuery.of(context).size.height,
          child: SingleChildScrollView(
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
                                color: darkMode
                                    ? Colors.white70
                                    : Colors.black45,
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
                            if (logged) {
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  actions: [
                                    InkWell(
                                      onTap: () async {
                                        await FirebaseAuth.instance.signOut();
                                        if (!context.mounted) return;
                                        setState(() {
                                          logged = false;
                                        });
                                        Navigator.pop(context);
                                      },
                                      child: Text("Confirm"),
                                    ),
                                    SizedBox(width: 5),
                                    InkWell(
                                      onTap: () => Navigator.pop(context),
                                      child: Text(
                                        "Cancel",
                                        style: TextStyle(color: Colors.black38),
                                      ),
                                    ),
                                  ],
                                  content: SizedBox(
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
                            } else {
                              _emailController.clear();
                              _passwordController.clear();
                              tryLogin = false;
                              String? errorMessage;

                              showDialog(
                                context: context,
                                builder: (_) {
                                  return StatefulBuilder(
                                    builder: (BuildContext dialogContext, setDialogState) {
                                      Future<void> submit() async {
                                        final email = _emailController.text
                                            .trim();
                                        final password =
                                            _passwordController.text;

                                        if (email.isEmpty || password.isEmpty) {
                                          setDialogState(() {
                                            errorMessage = "Email and password are required.";
                                          });
                                          return;
                                        }

                                        setDialogState(() {
                                          tryLogin = true;
                                          errorMessage = null;
                                        });

                                        final scaffoldMessenger =
                                            ScaffoldMessenger.of(context);
                                        try {
                                          if (register) {
                                            await FirebaseAuth.instance
                                                .createUserWithEmailAndPassword(
                                                  email: email,
                                                  password: password,
                                                );
                                          } else {
                                            await FirebaseAuth.instance
                                                .signInWithEmailAndPassword(
                                                  email: email,
                                                  password: password,
                                                );
                                          }

                                          if (!mounted) return;
                                          setState(() {
                                            logged = true;
                                            tryLogin = false;
                                          });
                                          if (dialogContext.mounted) {
                                            Navigator.pop(dialogContext);
                                          }
                                          scaffoldMessenger.showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                register
                                                    ? "Account created successfully."
                                                    : "Logged in successfully.",
                                              ),
                                            ),
                                          );
                                        } on FirebaseAuthException catch (e) {
                                          setDialogState(() {
                                            tryLogin = false;
                                            errorMessage =
                                                e.message ??
                                                "Authentication failed.";
                                          });
                                        } catch (_) {
                                          setDialogState(() {
                                            tryLogin = false;
                                            errorMessage = "Something went wrong. Please try again.";
                                          });
                                        }
                                      }

                                      return AlertDialog(
                                        backgroundColor: Colors.white,
                                        contentPadding: EdgeInsets.all(0),
                                        content: SizedBox(
                                          width: MediaQuery.of(dialogContext)
                                              .size
                                              .width,
                                          height:
                                              MediaQuery.of(dialogContext)
                                                  .size
                                                  .height *
                                              0.55,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              SizedBox(height: 50),
                                              Text(
                                                register
                                                    ? "Register"
                                                    : "Log In",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 25,
                                                  color: darkMode
                                                      ? const Color.fromARGB(
                                                          255,
                                                          23,
                                                          43,
                                                          78,
                                                        )
                                                      : const Color.fromARGB(
                                                          172,
                                                          68,
                                                          137,
                                                          255,
                                                        ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(
                                                            dialogContext,
                                                          ).size.width *
                                                          0.70,
                                                      margin: EdgeInsets.all(
                                                        10,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                          width: 2,
                                                          color: Colors
                                                              .transparent,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                      ),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Container(
                                                            margin:
                                                                EdgeInsets.all(
                                                                  10,
                                                                ),
                                                            width: 350,
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text("Email:"),
                                                                TextField(
                                                                  controller:
                                                                      _emailController,
                                                                  keyboardType:
                                                                      TextInputType
                                                                          .emailAddress,
                                                                  decoration: InputDecoration(
                                                                    isDense:
                                                                        true,
                                                                    prefixIcon:
                                                                        Icon(
                                                                          Icons
                                                                              .person_2_outlined,
                                                                        ),
                                                                    hintText: "sleepypanda@gmail.com",
                                                                    border:
                                                                        OutlineInputBorder(),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Container(
                                                            margin:
                                                                EdgeInsets.all(
                                                                  10,
                                                                ),
                                                            width: 350,
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  "Password:",
                                                                ),
                                                                TextField(
                                                                  controller:
                                                                      _passwordController,
                                                                  obscureText:
                                                                      !_showPass,
                                                                  decoration: InputDecoration(
                                                                    prefixIcon: InkWell(
                                                                      onTap: () {
                                                                        setDialogState(() {
                                                                          _showPass =
                                                                              !_showPass;
                                                                        });
                                                                      },
                                                                      child: Icon(
                                                                        _showPass
                                                                            ? Icons.visibility_off_outlined
                                                                            : Icons.remove_red_eye_outlined,
                                                                      ),
                                                                    ),
                                                                    hintText: "*******",
                                                                    border:
                                                                        OutlineInputBorder(),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          if (errorMessage !=
                                                              null)
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        10,
                                                                  ),
                                                              child: Text(
                                                                errorMessage!,
                                                                style: TextStyle(
                                                                  color: Colors
                                                                      .red
                                                                      .shade700,
                                                                  fontSize: 12,
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                            ),
                                                          SizedBox(height: 20),
                                                          InkWell(
                                                            onTap: tryLogin
                                                                ? null
                                                                : submit,
                                                            child: AnimatedContainer(
                                                              duration: Duration(
                                                                milliseconds:
                                                                    darkMode
                                                                    ? 300
                                                                    : 0,
                                                              ),
                                                              padding:
                                                                  EdgeInsets.fromLTRB(
                                                                    25,
                                                                    4,
                                                                    25,
                                                                    4,
                                                                  ),
                                                              decoration: BoxDecoration(
                                                                color: tryLogin
                                                                    ? (darkMode
                                                                          ? const Color.fromARGB(
                                                                              215,
                                                                              58,
                                                                              77,
                                                                              109,
                                                                            )
                                                                          : const Color.fromARGB(
                                                                              255,
                                                                              132,
                                                                              170,
                                                                              236,
                                                                            ))
                                                                    : Colors
                                                                          .transparent,
                                                                border: Border.all(
                                                                  width: 2,
                                                                  color:
                                                                      darkMode
                                                                      ? const Color.fromARGB(
                                                                          113,
                                                                          9,
                                                                          41,
                                                                          78,
                                                                        )
                                                                      : const Color.fromARGB(
                                                                          131,
                                                                          113,
                                                                          157,
                                                                          233,
                                                                        ),
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      10,
                                                                    ),
                                                              ),
                                                              child: Text(
                                                                register
                                                                    ? (tryLogin
                                                                          ? "creating"
                                                                          : "register")
                                                                    : (tryLogin
                                                                          ? "Logging"
                                                                          : "Login"),
                                                                style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight(
                                                                        420,
                                                                      ),
                                                                  color:
                                                                      tryLogin
                                                                      ? Colors
                                                                            .white70
                                                                      : Colors
                                                                            .black87,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(height: 15),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  8.0,
                                                                ),
                                                            child: InkWell(
                                                              onTap: tryLogin
                                                                  ? null
                                                                  : () {
                                                                      setDialogState(() {
                                                                        register =
                                                                            !register;
                                                                        errorMessage =
                                                                            null;
                                                                      });
                                                                    },
                                                              child: tryLogin
                                                                  ? SizedBox(
                                                                      height:
                                                                          10,
                                                                      child: CircularProgressIndicator(
                                                                        color:
                                                                            darkMode
                                                                            ? const Color.fromARGB(
                                                                                136,
                                                                                4,
                                                                                21,
                                                                                36,
                                                                              )
                                                                            : const Color.fromARGB(
                                                                                255,
                                                                                149,
                                                                                180,
                                                                                233,
                                                                              ),
                                                                      ),
                                                                    )
                                                                  : Text(
                                                                      register
                                                                          ? "Already Have An Account?"
                                                                          : "Create a New Account",
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .black54,
                                                                        decoration:
                                                                            TextDecoration.underline,
                                                                      ),
                                                                    ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            }
                          },
                          child: Icon(
                            logged
                                ? Icons.login_outlined
                                : Icons.logout_outlined,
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
                settingsCard(Icons.colorize_outlined, "Theme", darkMode, (
                  value,
                ) {
                  _setDarkMode(value);
                }),
                settingsCard(Icons.workspace_premium_outlined, "Upgade To Premium", premium, (
                  value,
                ) {
                  setState(() {
                    premium = value;
                  });

                  if (value) {
                    showDialog(
                      context: context,
                      builder: (_) => StatefulBuilder(
                        builder: (BuildContext context, setState) {
                          return AlertDialog(
                            backgroundColor: Colors.white,
                            content: SizedBox(
                              height: 450,
                              child: showBeta
                                  ? Column(
                                      children: [
                                        Text(
                                          "Become a beta Tester",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            SizedBox(height: 20),
                                            Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Text(
                                                "gain access to apps and games currently in development and be one of the first people to try them out and help sculpt it to its final version",
                                                style: TextStyle(
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                            ),

                                            SizedBox(height: 10),
                                            Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Text(
                                                "Email:",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Center(
                                              child: SizedBox(
                                                width: 250,
                                                child: TextField(
                                                  controller: _betaController,
                                                  autocorrect: true,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    hintText:
                                                        "youremail@gmail.com",
                                                    border:
                                                        OutlineInputBorder(),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Center(
                                              child: InkWell(
                                                hoverColor: Colors.transparent,

                                                onTap: () async {
                                                  final email = _betaController
                                                      .text
                                                      .trim();
                                                  if (email.isEmpty) {
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          'Enter your email first.',
                                                        ),
                                                      ),
                                                    );
                                                    return;
                                                  }

                                                  try {
                                                    final response = await http
                                                        .post(
                                                          Uri.parse(
                                                            'https://my-personal-canvas-default-rtdb.firebaseio.com/Sleepypanda/contact_messages.json',
                                                          ),

                                                          body: jsonEncode({
                                                            'email': email,
                                                            'message': 'User from Studipal Mobile signed up to be a beta tester',
                                                            'app': 'Studipal',
                                                            'timestamp':
                                                                DateTime.now()
                                                                    .toIso8601String(),
                                                          }),
                                                        );

                                                    if (!context.mounted) {
                                                      return;
                                                    }
                                                    if (response.statusCode <
                                                            200 ||
                                                        response.statusCode >=
                                                            300) {
                                                      throw http.ClientException(
                                                        'Firebase returned ${response.statusCode}: ${response.body}',
                                                      );
                                                    }

                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          'Successfully applied to be a beta tester.',
                                                        ),
                                                      ),
                                                    );
                                                  } catch (error) {
                                                    if (!context.mounted) {
                                                      return;
                                                    }
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'Could not submit your application: $error',
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                },
                                                child: Container(
                                                  margin: EdgeInsets.all(15),
                                                  padding: EdgeInsets.fromLTRB(
                                                    30,
                                                    4,
                                                    30,
                                                    4,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    border: Border.all(
                                                      width: 2,
                                                      color:
                                                          const Color.fromARGB(
                                                            185,
                                                            21,
                                                            83,
                                                            78,
                                                          ),
                                                    ),
                                                    color: showBeta
                                                        ? const Color.fromARGB(
                                                            211,
                                                            54,
                                                            110,
                                                            117,
                                                          )
                                                        : const Color.fromARGB(
                                                            255,
                                                            54,
                                                            110,
                                                            117,
                                                          ),
                                                  ),
                                                  child: Text(
                                                    "Submit",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: showBeta
                                                          ? Colors.white60
                                                          : Colors.white70,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 25),
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  showBeta = false;
                                                });
                                              },
                                              child: Text(
                                                "Improve your experience?",
                                                style: TextStyle(
                                                  color: Colors.black54,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                                  : Column(
                                      children: [
                                        Text(
                                          "Upgrade to Premium",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              perkItem(
                                                Icons.abc,
                                                "Remove all Ads",
                                                context,
                                              ),
                                              perkItem(
                                                Icons.abc,
                                                "unlimited uploads and storage ",
                                                context,
                                              ),
                                              perkItem(
                                                Icons.abc,
                                                "unlimited refreshes requests ",
                                                context,
                                              ),
                                              perkItem(
                                                Icons.abc,
                                                "Break Timer now has sound Notification",
                                                context,
                                              ),
                                              perkItem(
                                                Icons.abc,
                                                "More Generated Quizzes and Flash Cards ",
                                                context,
                                              ),
                                              SizedBox(height: 15),
                                              Center(
                                                child: InkWell(
                                                  onTap: () {},

                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.fromLTRB(
                                                          20,
                                                          4,
                                                          20,
                                                          4,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      color: showBeta
                                                          ? const Color.fromARGB(
                                                              61,
                                                              28,
                                                              95,
                                                              126,
                                                            )
                                                          : Colors.transparent,
                                                      border: Border.all(
                                                        width: 3,
                                                        color:
                                                            const Color.fromARGB(
                                                              96,
                                                              28,
                                                              95,
                                                              126,
                                                            ),
                                                      ),
                                                    ),
                                                    child: Text(
                                                      "\$9.99 lifetime",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            const Color.fromARGB(
                                                              184,
                                                              2,
                                                              24,
                                                              34,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              showBeta = true;
                                            });
                                          },
                                          child: Text(
                                            "Become a Beta Tester?",
                                            style: TextStyle(
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                      ],
                                    ),
                            ),
                          );
                        },
                      ),
                    );
                  }

                  setState(() {
                    premium = false;
                  });
                }),
                settingsCard(Icons.star_border_outlined, "Rate Us", rate, (
                  value,
                ) {
                  setState(() {
                    rate = value;

                    if (!rate) return;

                    launch_url.launchUrl(
                      mode: launch_url.LaunchMode.inAppWebView,
                      Uri.parse("https://drew099990.github.io/sleepy-panda/"),
                    );
                  });
                }),
                settingsCard(
                  Icons.app_registration_outlined,
                  "Check Out Similar Apps",
                  apps,
                  (value) {
                    setState(() {
                      apps = value;
                      if (!apps) return;

                      launch_url.launchUrl(
                        mode: launch_url.LaunchMode.inAppWebView,
                        Uri.parse("https://drew099990.github.io/sleepy-panda/"),
                      );
                    });
                  },
                ),
                settingsCard(Icons.face_6_outlined, "Support Us?", support, (
                  value,
                ) {
                  setState(() {
                    support = value;
                    if (!support) return;
                    launch_url.launchUrl(
                      mode: launch_url.LaunchMode.inAppWebView,
                      Uri.parse("https://drew099990.github.io/sleepy-panda/"),
                    );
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
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget settingsCard(
  IconData icon,
  String title,
  bool active,
  ValueChanged func,
) {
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
                title,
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

Widget perkItem(IconData icon, String perk, BuildContext context) {
  return Container(
    margin: EdgeInsets.fromLTRB(5, 10, 5, 10),
    padding: EdgeInsets.all(3),
    decoration: BoxDecoration(
      border: Border.all(width: 2, color: const Color.fromARGB(176, 8, 45, 54)),
      borderRadius: BorderRadius.circular(15),
    ),

    child: Row(
      children: [
        Icon(
          Icons.star_border_outlined,
          color: const Color.fromARGB(207, 23, 67, 97),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.50,
          child: Text(
            perk,
            maxLines: 3,
            softWrap: true,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    ),
  );
}
