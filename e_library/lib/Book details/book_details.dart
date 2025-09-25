import 'package:flutter/material.dart';

class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "Book Details",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF1E3C72),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Cover
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/images/book_cover.png", // Replace with actual cover
                  height: 220,
                  width: 160,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Title & Author
            Text(
              "The Great Gatsby",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "by F. Scott Fitzgerald",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 10),

            // Genre & Published Year
            Row(
              children: [
                _buildTag(Icons.category, "Classic"),
                const SizedBox(width: 10),
                _buildTag(Icons.calendar_today, "1925"),
              ],
            ),
            const SizedBox(height: 20),

            // Book Description
            Text(
              "Description",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "The Great Gatsby is a 1925 novel by American writer "
                  "F. Scott Fitzgerald. Set in the Jazz Age on Long Island, "
                  "the novel depicts narrator Nick Carraway’s interactions "
                  "with mysterious millionaire Jay Gatsby and Gatsby’s obsession "
                  "with reuniting with his former lover, Daisy Buchanan.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 25),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3C72),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      // Borrow / Download logic
                    },
                    icon: const Icon(Icons.download),
                    label: const Text("Borrow / Download"),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.favorite_border,
                      color: Color(0xFF1E3C72), size: 28),
                  onPressed: () {
                    // Add to favorites logic
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Read Button
            Center(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF1E3C72), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                ),
                onPressed: () {
                  // Open book reader page
                },
                icon: const Icon(Icons.menu_book, color: Color(0xFF1E3C72)),
                label: const Text(
                  "Read Now",
                  style: TextStyle(color: Color(0xFF1E3C72)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Small info tag widget
  Widget _buildTag(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE9F0FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFF1E3C72)),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(color: Color(0xFF1E3C72), fontSize: 13),
          ),
        ],
      ),
    );
  }
}
