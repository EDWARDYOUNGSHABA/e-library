import 'package:flutter/material.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final double rating;
  final String? coverUrl;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.rating = 0,
    this.coverUrl,
  });
}

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final List<Book> favorites = [
    Book(
        id: '1',
        title: 'Clean Code',
        author: 'Robert C. Martin',
        rating: 4.5),
    Book(
        id: '2',
        title: 'Flutter in Action',
        author: 'Eric Windmill',
        rating: 4.0),
  ];

  void _removeFavorite(String id) {
    setState(() {
      favorites.removeWhere((book) => book.id == id);
    });
  }

  Widget _buildRatingStars(double rating) {
    List<Widget> stars = [];
    for (int i = 0; i < 5; i++) {
      if (i < rating.floor()) {
        stars.add(const Icon(Icons.star, size: 16, color: Colors.amber));
      } else if (i < rating) {
        stars.add(const Icon(Icons.star_half, size: 16, color: Colors.amber));
      } else {
        stars.add(const Icon(Icons.star_border, size: 16, color: Colors.amber));
      }
    }
    return Row(children: stars);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: const Color(0xFF1E3C72),
      ),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final book = favorites[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 2,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: book.coverUrl != null
                  ? Image.network(
                book.coverUrl!,
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              )
                  : const Icon(Icons.book, size: 50),
              title: Text(book.title),
              subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(book.author),
                    const SizedBox(height: 4),
                    _buildRatingStars(book.rating),
                  ]),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _removeFavorite(book.id),
              ),
              onTap: () {
                // TODO: navigate to Book Details Page
              },
            ),
          );
        },
      ),
    );
  }
}
