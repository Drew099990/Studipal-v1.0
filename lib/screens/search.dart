import "package:flutter/material.dart";

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: darkMode ? const Color.fromARGB(146, 61, 46, 6) : Colors.white,

        child: SafeArea(
          child: Container(
            color: darkMode ? const Color.fromARGB(185, 0, 0, 0) : Colors.white,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 3,
                      color: darkMode ? Colors.white24 : Colors.black26,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          autofocus: true,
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

                      const SizedBox(width: 20),

                      Icon(
                        Icons.search,
                        color: darkMode ? Colors.white70 : Colors.black45,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      "All previous Uploads And History Will Be shown Here",
                      style: TextStyle(
                        color: darkMode ? Colors.white70 : Colors.black45,
                      ),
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
}
