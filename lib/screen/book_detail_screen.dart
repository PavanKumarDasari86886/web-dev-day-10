import 'package:flutter/material.dart';
import '../models/book.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Details"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= Book Cover =================
            Container(
              width: double.infinity,
              height: 320,

              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff4F46E5), Color(0xff7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              child: Center(
                child: Container(
                  width: 180,
                  height: 250,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),

                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 15,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.menu_book_rounded,
                    size: 100,
                    color: Colors.indigo,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "by ${book.author}",
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),

                      const SizedBox(width: 6),

                      Text(
                        book.rating.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      Chip(
                        backgroundColor: Colors.indigo.shade100,
                        label: Text(
                          book.category,
                          style: const TextStyle(
                            color: Colors.indigo,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Icon(Icons.currency_rupee, color: Colors.green),

                      Text(
                        book.price.toStringAsFixed(0),
                        style: const TextStyle(
                          fontSize: 30,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  const Divider(),

                  // ================= Description =================
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    book.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ================= Book Information =================
                  const Text(
                    "Book Information",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(15),

                            child: Column(
                              children: [
                                const Icon(
                                  Icons.menu_book,
                                  color: Colors.indigo,
                                  size: 35,
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  "${book.pages}",
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const Text("Pages"),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(15),

                            child: Column(
                              children: [
                                const Icon(
                                  Icons.language,
                                  color: Colors.green,
                                  size: 35,
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  book.language,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const Text("Language"),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(15),

                            child: Column(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  color: Colors.orange,
                                  size: 35,
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  "${book.publishedYear}",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const Text("Published"),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(15),

                            child: Column(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 35,
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  book.rating.toString(),
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const Text("Rating"),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ================= Reading Progress =================
                  const Text(
                    "Reading Progress",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: book.readingProgress,
                      minHeight: 12,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "${(book.readingProgress * 100).toInt()}% Completed",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ===================== Action Buttons =====================
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Book added to your Library 📚"),
                              ),
                            );
                          },
                          icon: const Icon(Icons.library_add),
                          label: const Text("Library"),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Added to Favorites ❤️"),
                              ),
                            );
                          },
                          icon: const Icon(Icons.favorite),
                          label: const Text("Favorite"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ===================== Start Reading =====================
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Opening ${book.title}...")),
                        );
                      },

                      icon: const Icon(Icons.menu_book),

                      label: const Text(
                        "Start Reading",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  // ===================== Reader Reviews =====================
                  const Text(
                    "Reader Reviews",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),

                      title: const Text("Rahul Sharma"),

                      subtitle: const Text(
                        "Amazing book! Highly recommended for every reader.",
                      ),

                      trailing: const Icon(Icons.star, color: Colors.amber),
                    ),
                  ),

                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),

                      title: const Text("Priya Patel"),

                      subtitle: const Text(
                        "One of my favourite books. Easy to understand and inspiring.",
                      ),

                      trailing: const Icon(Icons.star, color: Colors.amber),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ===================== Related Books =====================
                  const Text(
                    "Related Books",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 220,

                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,

                      itemCount: 5,

                      itemBuilder: (context, index) {
                        return Container(
                          width: 150,
                          margin: const EdgeInsets.only(right: 15),

                          child: Card(
                            elevation: 5,

                            child: Padding(
                              padding: const EdgeInsets.all(12),

                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [
                                  const Icon(
                                    Icons.menu_book,
                                    size: 60,
                                    color: Colors.indigo,
                                  ),

                                  const SizedBox(height: 12),

                                  Text(
                                    "Book ${index + 1}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),

                                  const SizedBox(height: 6),

                                  const Text(
                                    "Recommended",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
