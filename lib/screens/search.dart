import "package:flutter/material.dart";

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: Container(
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
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
                SizedBox(width: 10),
                Icon(Icons.menu_book_rounded, color: Colors.black45, size: 22),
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
    );
  }
}
