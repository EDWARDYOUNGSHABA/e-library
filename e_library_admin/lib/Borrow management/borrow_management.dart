import 'package:flutter/material.dart';

class BorrowReturnPage extends StatefulWidget {
  const BorrowReturnPage({super.key});

  @override
  State<BorrowReturnPage> createState() => _BorrowReturnPageState();
}

class _BorrowReturnPageState extends State<BorrowReturnPage> {
  List<Map<String, dynamic>> requests = [
    {
      "user": "Alice",
      "book": "Flutter Basics",
      "borrowDate": "2025-08-22",
      "returnDate": "2025-08-29",
      "status": "Pending"
    },
    {
      "user": "Bob",
      "book": "Dart Deep Dive",
      "borrowDate": "2025-08-21",
      "returnDate": "2025-08-28",
      "status": "Approved"
    },
  ];

  void _updateStatus(int index, String status) {
    setState(() {
      requests[index]["status"] = status;
    });
  }

  Color _statusColor(String status) {
    switch (status) {
      case "Approved":
        return Colors.green;
      case "Rejected":
        return Colors.red;
      case "Pending":
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Borrow/Return Management"),
        backgroundColor: const Color(0xFF1E3C72),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final req = requests[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(req["book"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _statusColor(req["status"]),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            req["status"],
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text("User: ${req["user"]}", style: const TextStyle(fontSize: 16)),
                    Text("Borrow Date: ${req["borrowDate"]}", style: const TextStyle(fontSize: 14, color: Colors.grey)),
                    Text("Return Date: ${req["returnDate"]}", style: const TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton.icon(
                          onPressed: req["status"] == "Pending" ? () => _updateStatus(index, "Approved") : null,
                          icon: const Icon(Icons.check),
                          label: const Text("Approve"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: req["status"] == "Pending" ? () => _updateStatus(index, "Rejected") : null,
                          icon: const Icon(Icons.close),
                          label: const Text("Reject"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
