import 'package:flutter/material.dart';
import '../diary_list.dart'; // Import untuk melihat senarai nota

class SearchAndMenu extends StatelessWidget {
  const SearchAndMenu({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // BUTANG CARIAN (Search)
          IconButton(
            onPressed: () {
              // Menjalankan fungsi carian Flutter
              showSearch(
                context: context,
                delegate: MyDiarySearch(),
              );
            },
            icon: const Icon(Icons.search_rounded),
            iconSize: 30.0,
          ),
          
          // BUTANG MENU (Lihat Nota)
          IconButton(
            onPressed: () {
              // Navigasi ke skrin DiaryListScreen untuk tengok nota
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DiaryListScreen()),
              );
            },
            icon: const Icon(Icons.short_text_rounded),
            iconSize: 30.0,
          ),
        ],
      ),
    );
  }
}

// --- LOGIK CARIAN (Search Delegate) ---
class MyDiarySearch extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = ''; // Padam teks carian
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null); // Tutup skrin carian
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // Paparkan hasil carian berdasarkan 'query'
    return Center(
      child: Text(
        "Find notes: '$query'",
        style: const TextStyle(fontSize: 18),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // Cadangan yang muncul semasa menaip
    return const Center(
      child: Text("Search your diary notes here..."),
    );
  }
}