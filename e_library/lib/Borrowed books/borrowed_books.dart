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

class BorrowedBooksPage extends StatefulWidget {
  const BorrowedBooksPage({super.key});

  @override
  State<BorrowedBooksPage> createState() => _BorrowedBooksPageState();
}

class _BorrowedBooksPageState extends State<BorrowedBooksPage> {
  final List<Book> borrowedBooks = [];

  // Example list of books to borrow/download
  final List<Book> availableBooks = List.generate(
    6,
        (i) => Book(
      id: '$i',
      title: 'Book ${i + 1}',
      author: 'Author ${i + 1}',
      rating: 4.0 + (i % 2) * 0.5,
    ),
  );

  void _borrowBook(Book book) {
    if (!borrowedBooks.any((b) => b.id == book.id)) {
      setState(() {
        borrowedBooks.add(book);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${book.title} borrowed/downloaded!'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Widget _buildRatingStars(double rating) {
    return Row(
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return const Icon(Icons.star, color: Colors.amber, size: 16);
        } else if (i < rating) {
          return const Icon(Icons.star_half, color: Colors.amber, size: 16);
        } else {
          return const Icon(Icons.star_border, color: Colors.amber, size: 16);
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Borrow / Download Books"),
        backgroundColor: const Color(0xFF1E3C72),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Available Books",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              flex: 2,
              child: GridView.builder(
                itemCount: availableBooks.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
                itemBuilder: (context, index) {
                  final book = availableBooks[index];
                  final isBorrowed = borrowedBooks.any((b) => b.id == book.id);

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Center(
                              child: book.coverUrl != null
                                  ? Image.network(book.coverUrl!, fit: BoxFit.cover)
                                  : const Icon(Icons.book, size: 50, color: Colors.blue),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(book.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(book.author,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                          const SizedBox(height: 4),
                          _buildRatingStars(book.rating),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            icon: Icon(isBorrowed
                                ? Icons.check
                                : Icons.download_rounded),
                            label: Text(isBorrowed ? "Borrowed" : "Borrow"),
                            onPressed: isBorrowed ? null : () => _borrowBook(book),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              isBorrowed ? Colors.grey : const Color(0xFF1E3C72),
                              minimumSize: const Size(double.infinity, 36),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Borrowed / Downloaded Books",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              flex: 1,
              child: borrowedBooks.isEmpty
                  ? const Center(child: Text("No books borrowed yet"))
                  : ListView.builder(
                itemCount: borrowedBooks.length,
                itemBuilder: (context, index) {
                  final book = borrowedBooks[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      leading: const Icon(Icons.book_rounded, size: 40),
                      title: Text(book.title),
                      subtitle: Text(book.author),
                      onTap: () {
                        // TODO: Open book offline (PDF/ePub)
                      },
                    ),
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
