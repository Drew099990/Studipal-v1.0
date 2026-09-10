import "package:flutter/material.dart";

class Multiple extends StatelessWidget {
  Multiple({super.key});
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
