// Updated HomeScreen template for BookVerse
// Replace your existing lib/screen/home_screen.dart with this file.
// NOTE: This file assumes you already have:
// - book_data.dart
// - book_card.dart
// - category_card.dart
// - favorites_screen.dart
// - book_detail_screen.dart

import 'package:flutter/material.dart';

import '../data/book_data.dart';
import '../widgets/book_card.dart';
import '../widgets/category_card.dart';
import 'book_detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📚 BookVerse"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Pavan Kumar"),
              accountEmail: Text("BookVerse Reader"),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text("Favorites"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xff4F46E5), Color(0xff7C3AED)],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome Back 👋",
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 8),
                Text(
                  "Discover Your Next Favorite Book",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Categories",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              CategoryCard(
                title: "Technology",
                icon: Icons.computer,
                color: Colors.blue,
              ),
              CategoryCard(
                title: "Business",
                icon: Icons.business_center,
                color: Colors.deepPurple,
              ),
              CategoryCard(
                title: "Science",
                icon: Icons.science,
                color: Colors.green,
              ),
              CategoryCard(
                title: "Self Help",
                icon: Icons.psychology,
                color: Colors.orange,
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            "Trending Books",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          ListView.builder(
            itemCount: bookData.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => BookCard(
              book: bookData[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookDetailScreen(book: bookData[index]),
                  ),
                );
              },
              onFavorite: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "${bookData[index].title} added to favorites",
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
