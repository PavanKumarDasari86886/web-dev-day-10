import 'package:flutter/material.dart';

import '../data/book_data.dart';
import '../widgets/book_card.dart';
import 'book_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    final libraryBooks = bookData.where((book) {
      return book.title.toLowerCase().contains(searchText.toLowerCase()) ||
          book.author.toLowerCase().contains(searchText.toLowerCase()) ||
          book.category.toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("📚 My Library"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search your library...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // Library Stats
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 4,

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        children: [
                          const Icon(
                            Icons.library_books,
                            color: Colors.indigo,
                            size: 40,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "${libraryBooks.length}",
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text("Books"),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Card(
                    elevation: 4,

                    child: const Padding(
                      padding: EdgeInsets.all(16),

                      child: Column(
                        children: [
                          Icon(
                            Icons.auto_stories,
                            color: Colors.orange,
                            size: 40,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "75%",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text("Progress"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: libraryBooks.isEmpty
                  ? const Center(
                      child: Text(
                        "No Books Found",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: libraryBooks.length,

                      itemBuilder: (context, index) {
                        return BookCard(
                          book: libraryBooks[index],

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    BookDetailScreen(book: libraryBooks[index]),
                              ),
                            );
                          },

                          onFavorite: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${libraryBooks[index].title} added to Favorites ❤️",
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
