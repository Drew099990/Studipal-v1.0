import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: Colors.black26),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  // Logo
                  const Row(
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
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.menu_book_rounded,
                        color: Colors.black45,
                        size: 22,
                      ),
                    ],
                  ),

                  const SizedBox(width: 20),

                  // Search field – expands to fill remaining space
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search...",
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Extra text (you can remove this if not needed)
                  const Text("search"),
                ],
              ),
            ),

            SizedBox(height: 80),
            Text("select Pdf or Word document "),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(100),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: DashedBorder(
                  color: Colors.black26,
                  width: 3,
                  dashLength: 8,
                  dashGap: 4,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Icon(Icons.add, color: Colors.black45),
            ),
            SizedBox(height: 30),
            Text(
              "Studipal your all in one study tool ",
              style: TextStyle(color: Colors.black26),
            ),
            SizedBox(height: 50),

            Container(
              padding: EdgeInsets.fromLTRB(30, 10, 30, 10),
              decoration: BoxDecoration(
                border: Border.all(
                  width: 2,
                  color: const Color.fromARGB(160, 81, 116, 139),
                ),
                borderRadius: BorderRadius.circular(8),
                color: const Color.fromARGB(255, 164, 200, 230),
              ),
              child: Text(
                "Select Files",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
