import 'dart:async';

import "package:flutter/material.dart";
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';

final FlutterLocalNotificationsPlugin _notifications =
    FlutterLocalNotificationsPlugin();
bool _notificationsInitialized = false;

Future<void> _initializeNotifications() async {
  if (_notificationsInitialized) {
    return;
  }

  const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
  const iosSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );
  const settings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  await _notifications.initialize(settings: settings);
  await _notifications
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.requestNotificationsPermission();
  _notificationsInitialized = true;
}

Future<void> _showTimerCompleteNotification() async {
  await _initializeNotifications();
  const details = NotificationDetails(
    android: AndroidNotificationDetails(
      'study_timer',
      'Study timer',
      channelDescription: 'Notifications when a study timer finishes',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  await _notifications.show(
    id: 0,
    title: 'Timer complete',
    body: 'your break is over, lets get back to it .',
    notificationDetails: details,
  );
}

class Alarm extends StatefulWidget {
  const Alarm({super.key});

  @override
  State<Alarm> createState() => _EssayState();
}

class _EssayState extends State<Alarm> {
  bool darkMode = false;
  bool countDown = false;
  int seconds = 0;
  int minutes = 0;
  int hour = 0;
  int custom = 5;
  int stopTime = 9;
  bool tapCustom = false;
  bool uploaded = false;
  bool tapSecondary = false;
  bool started = false;
  @override
  void initState() {
    super.initState();
    _initializeNotifications();

    final themeBox = Hive.box("theme");

    if (themeBox.isEmpty) {
      themeBox.put("dark", darkMode);
    }

    darkMode = themeBox.get("dark", defaultValue: false);
  }

  Timer? timer;

  void tick() {
    if (seconds < 59) {
      setState(() => seconds++);
      return;
    }

    if (minutes + 1 >= stopTime) {
      setState(() {
        minutes = stopTime;
        seconds = 0;
        countDown = false;
      });
      timer?.cancel();
      timer = null;
      _showTimerCompleteNotification();
      return;
    }

    setState(() {
      minutes++;
      seconds = 0;
    });
  }

  void toggleTimer() {
    if (countDown && (stopTime != minutes)) {
      setState(() {
        timer?.cancel();
        timer = null;
        countDown = !countDown;
      });
    } else {
      setState(() {
        countDown = !countDown;
        timer?.cancel();
        timer = null;
        countDown = true;
        timer = Timer.periodic(Duration(seconds: 1), (timer) => tick());
      });
    }
  }

  void startTimer(int stop) {
    setState(() {
      timer?.cancel();
      timer = null;

      stopTime = stop;

      if (stopTime == minutes) {
        timer?.cancel();
        timer = null;
        countDown = false;
      } else {
        countDown = true;
        timer = Timer.periodic(Duration(seconds: 1), (timer) => tick());
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    timer?.cancel();
    timer = null;
    super.dispose();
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
                Divider(),
                SizedBox(height: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          (stopTime == minutes ||
                                  stopTime < minutes ||
                                  !countDown)
                              ? InkWell(
                                  onTap: () {
                                    setState(() {
                                      custom = 5;
                                      minutes = 0;
                                      seconds = 0;
                                    });
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 2,
                                        color: darkMode
                                            ? Colors.white60
                                            : Colors.black54,
                                      ),
                                      borderRadius: BorderRadius.circular(59),
                                    ),
                                    child: Icon(
                                      Icons.refresh_outlined,
                                      color: darkMode
                                          ? Colors.white54
                                          : Colors.black54,
                                    ),
                                  ),
                                )
                              : SizedBox(height: 30),

                          SizedBox(height: 2),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                margin: EdgeInsets.all(20),
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 2,
                                    color: darkMode
                                        ? Colors.white60
                                        : const Color.fromARGB(176, 0, 0, 0),
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  "$minutes".padLeft(2, "0"),
                                  style: TextStyle(
                                    fontSize: 30,
                                    color: darkMode
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                ),
                              ),
                              Text(
                                ":",
                                style: TextStyle(
                                  fontSize: 50,
                                  color: darkMode
                                      ? Colors.white70
                                      : Colors.black54,
                                ),
                              ),

                              Container(
                                margin: EdgeInsets.all(20),
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 2,
                                    color: darkMode
                                        ? Colors.white70
                                        : const Color.fromARGB(166, 0, 0, 0),
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  "$seconds".toString().padLeft(2, '0'),
                                  style: TextStyle(
                                    fontSize: 30,
                                    color: darkMode
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                hoverColor: Colors.transparent,

                                onTap: () {
                                  startTimer(custom);
                                },
                                child: Container(
                                  height: 50,
                                  width: 150,
                                  margin: EdgeInsets.all(20),
                                  padding: EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: tapCustom
                                        ? const Color.fromARGB(
                                            78,
                                            119,
                                            143,
                                            185,
                                          )
                                        : Colors.transparent,
                                    border: Border.all(
                                      width: tapCustom ? 3 : 2,
                                      color: darkMode
                                          ? Colors.white70
                                          : Colors.black38,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    "$custom min",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 25,
                                      color: darkMode
                                          ? Colors.white70
                                          : Colors.black54,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Divider(
                                thickness: 2,
                                color: darkMode
                                    ? Colors.white12
                                    : Colors.black12,
                              ),
                              SizedBox(height: 10),
                              InkWell(
                                hoverColor: Colors.transparent,

                                onTap: toggleTimer,
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 300),
                                  padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                                  margin: EdgeInsets.only(top: 10),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: 2,
                                      color: darkMode
                                          ? Colors.white70
                                          : Colors.black54,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    color: countDown
                                        ? const Color.fromARGB(199, 179, 58, 58)
                                        : Colors.transparent,
                                  ),
                                  child: countDown
                                      ? Icon(Icons.stop)
                                      : Text(
                                          "Start",
                                          style: TextStyle(
                                            fontSize: 20,
                                            color: darkMode
                                                ? Colors.white70
                                                : Colors.black54,
                                          ),
                                        ),
                                ),
                              ),
                              SizedBox(height: 20),
                              InkWell(
                                hoverColor: Colors.transparent,

                                onTap: () {
                                  tapCustom = false;
                                  tapSecondary = true;
                                  custom = 15;
                                  startTimer(15);
                                },
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            custom -= 1;
                                            stopTime = custom;
                                            tapCustom = true;
                                            if (custom <= minutes) {
                                              countDown = !countDown;
                                              timer?.cancel();
                                              timer = null;
                                            }
                                          });
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Icon(
                                            Icons.arrow_left_rounded,
                                            size: 90,
                                            color: darkMode
                                                ? Colors.white60
                                                : const Color.fromARGB(
                                                    158,
                                                    6,
                                                    16,
                                                    36,
                                                  ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: 70,
                                        width: 160,
                                        margin: EdgeInsets.fromLTRB(
                                          0,
                                          15,
                                          0,
                                          15,
                                        ),
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: tapSecondary
                                              ? const Color.fromARGB(
                                                  80,
                                                  66,
                                                  141,
                                                  105,
                                                )
                                              : const Color.fromARGB(
                                                  115,
                                                  66,
                                                  141,
                                                  105,
                                                ),
                                          border: Border.all(
                                            width: tapSecondary ? 3 : 2,
                                            color: const Color.fromARGB(
                                              83,
                                              0,
                                              0,
                                              0,
                                            ),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Text(
                                          "15 min",
                                          textAlign: TextAlign.center,

                                          style: TextStyle(
                                            fontSize: 30,
                                            color: darkMode
                                                ? Colors.white70
                                                : Colors.black87,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            custom += 1;
                                            stopTime = custom;
                                            tapCustom = true;
                                            if (custom <= minutes) {
                                              countDown = !countDown;
                                              timer?.cancel();
                                              timer = null;
                                            }
                                          });
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Icon(
                                            Icons.arrow_right_rounded,
                                            size: 90,
                                            color: darkMode
                                                ? Colors.white60
                                                : const Color.fromARGB(
                                                    158,
                                                    6,
                                                    16,
                                                    36,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              InkWell(
                                hoverColor: Colors.transparent,
                                onTap: () {
                                  setState(() {
                                    tapCustom = true;
                                    custom += 5;
                                    stopTime = custom;
                                    tapSecondary = false;
                                  });
                                },
                                child: Container(
                                  height: 40,
                                  width: 100,
                                  margin: EdgeInsets.all(20),
                                  padding: EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: tapCustom
                                        ? const Color.fromARGB(61, 54, 87, 145)
                                        : const Color.fromARGB(78, 54, 87, 145),
                                    border: Border.all(
                                      width: tapCustom ? 3 : 2,
                                      color: darkMode
                                          ? Colors.white70
                                          : Colors.black38,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    "Custom",
                                    textAlign: TextAlign.center,

                                    style: TextStyle(
                                      fontSize: 20,
                                      color: darkMode
                                          ? Colors.white70
                                          : Colors.black54,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Divider(
                            thickness: 2,
                            color: darkMode ? Colors.white12 : Colors.black12,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "You Do Not Need To Work",
                            style: TextStyle(
                              color: darkMode ? Colors.white38 : Colors.black38,
                            ),
                          ),
                          Text(
                            "Non Stop To Be Valuable",
                            style: TextStyle(
                              color: darkMode ? Colors.white38 : Colors.black38,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
