import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookManagementPage extends StatefulWidget {
  const BookManagementPage({super.key});

  @override
  State<BookManagementPage> createState() => _BookManagementPageState();
}

class _BookManagementPageState extends State<BookManagementPage> {
  final CollectionReference booksCollection =
  FirebaseFirestore.instance.collection('books');

  final _formKey = GlobalKey<FormState>();
  String? _title;
  String? _author;
  String? _category;
  XFile? _pickedFile;

  void _showAddBookDialog() {
    _title = null;
    _author = null;
    _category = null;
    _pickedFile = null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text("Add New Book"),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: SizedBox(
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(labelText: "Title"),
                      validator: (val) => val!.isEmpty ? "Enter title" : null,
                      onSaved: (val) => _title = val,
                    ),
                    TextFormField(
                      decoration: const InputDecoration(labelText: "Author"),
                      validator: (val) => val!.isEmpty ? "Enter author" : null,
                      onSaved: (val) => _author = val,
                    ),
                    TextFormField(
                      decoration: const InputDecoration(labelText: "Category"),
                      validator: (val) => val!.isEmpty ? "Enter category" : null,
                      onSaved: (val) => _category = val,
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final typeGroup = XTypeGroup(
                          label: 'Books',
                          extensions: ['pdf', 'epub', 'txt'],
                        );
                        final files = await openFiles(
                          acceptedTypeGroups: [typeGroup],
                        );
                        if (files.isNotEmpty) {
                          _pickedFile = files.first;
                          setStateDialog(() {});
                        }
                      },
                      icon: const Icon(Icons.upload_file),
                      label: const Text("Select Book File"),
                    ),
                    if (_pickedFile != null)
                      Text(
                        "Selected: ${_pickedFile!.name}",
                        style: const TextStyle(fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate() && _pickedFile != null) {
                  _formKey.currentState!.save();

                  try {
                    // Upload file to Firebase Storage
                    final storageRef = FirebaseStorage.instance
                        .ref()
                        .child('books/${_pickedFile!.name}');
                    await storageRef.putData(await _pickedFile!.readAsBytes());

                    final downloadUrl = await storageRef.getDownloadURL();

                    // Save metadata to Firestore
                    await booksCollection.add({
                      'title': _title,
                      'author': _author,
                      'category': _category,
                      'fileUrl': downloadUrl,
                      'uploadedAt': Timestamp.now(),
                    });

                    // Reset form & file for next upload
                    _formKey.currentState!.reset();
                    setStateDialog(() {
                      _pickedFile = null;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Book uploaded successfully!")),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error uploading book: $e")),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please fill all fields and select a book file"),
                    ),
                  );
                }
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteBook(String docId) async {
    await booksCollection.doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Management"),
        backgroundColor: const Color(0xFF1E3C72),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: _showAddBookDialog,
                icon: const Icon(Icons.add),
                label: const Text("Add New Book"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3C72),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: booksCollection
                    .orderBy('uploadedAt', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final books = snapshot.data!.docs;

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor:
                      MaterialStateProperty.all(Colors.indigo.shade50),
                      columnSpacing: 40,
                      dataRowHeight: 70,
                      headingTextStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          fontSize: 16),
                      columns: const [
                        DataColumn(label: Text("Title")),
                        DataColumn(label: Text("Author")),
                        DataColumn(label: Text("Category")),
                        DataColumn(label: Text("Actions")),
                      ],
                      rows: books.map((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        return DataRow(cells: [
                          DataCell(Text(data['title'],
                              style: const TextStyle(fontSize: 16))),
                          DataCell(Text(data['author'],
                              style: const TextStyle(fontSize: 16))),
                          DataCell(Text(data['category'],
                              style: const TextStyle(fontSize: 16))),
                          DataCell(Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteBook(doc.id),
                              ),
                            ],
                          )),
                        ]);
                      }).toList(),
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
