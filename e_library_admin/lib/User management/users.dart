import 'package:flutter/material.dart';

class UserManagementPage extends StatefulWidget {
  const UserManagementPage({super.key});

  @override
  State<UserManagementPage> createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage> {
  List<Map<String, String>> users = [
    {"name": "Alice", "email": "alice@email.com", "status": "Active", "borrowed": "3 books"},
    {"name": "Bob", "email": "bob@email.com", "status": "Blocked", "borrowed": "0 books"},
    {"name": "Charlie", "email": "charlie@email.com", "status": "Active", "borrowed": "2 books"},
    {"name": "David", "email": "david@email.com", "status": "Active", "borrowed": "1 book"},
    {"name": "Emma", "email": "emma@email.com", "status": "Blocked", "borrowed": "0 books"},
  ];

  void _toggleBlock(int index) {
    setState(() {
      users[index]["status"] =
      users[index]["status"] == "Active" ? "Blocked" : "Active";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Management"),
        backgroundColor: const Color(0xFF1E3C72),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            width: MediaQuery.of(context).size.width - 40, // large width
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(Colors.indigo.shade50),
              columnSpacing: 40,
              dataRowHeight: 70,
              headingTextStyle: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 16),
              columns: const [
                DataColumn(label: Text("Name")),
                DataColumn(label: Text("Email")),
                DataColumn(label: Text("Status")),
                DataColumn(label: Text("Borrowed")),
                DataColumn(label: Text("Actions")),
              ],
              rows: List<DataRow>.generate(
                users.length,
                    (index) => DataRow(
                  cells: [
                    DataCell(Text(users[index]["name"]!,
                        style: const TextStyle(fontSize: 16))),
                    DataCell(Text(users[index]["email"]!,
                        style: const TextStyle(fontSize: 16))),
                    DataCell(Text(
                      users[index]["status"]!,
                      style: TextStyle(
                        color: users[index]["status"] == "Active"
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    )),
                    DataCell(Text(users[index]["borrowed"]!,
                        style: const TextStyle(fontSize: 16))),
                    DataCell(
                      IconButton(
                        icon: Icon(
                          users[index]["status"] == "Active"
                              ? Icons.block
                              : Icons.check,
                          color: users[index]["status"] == "Active"
                              ? Colors.red
                              : Colors.green,
                        ),
                        onPressed: () => _toggleBlock(index),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
