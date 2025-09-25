import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';

class UploadBooksPage extends StatefulWidget {
  const UploadBooksPage({super.key});

  @override
  State<UploadBooksPage> createState() => _UploadBooksPageState();
}

class _UploadBooksPageState extends State<UploadBooksPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  XFile? _selectedFile;

  Future<void> _pickFile() async {
    const XTypeGroup typeGroup = XTypeGroup(
      label: 'PDF',
      extensions: ['pdf'],
    );

    final XFile? file = await openFile(acceptedTypeGroups: [typeGroup]);

    if (file != null) {
      setState(() {
        _selectedFile = file;
      });
    }
  }

  void _uploadBook() {
    if (_formKey.currentState!.validate() && _selectedFile != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("📚 Book uploaded successfully!")),
      );

      // TODO: Connect this to backend or Firebase storage
      debugPrint("Uploading Book...");
      debugPrint("Title: ${_titleController.text}");
      debugPrint("Author: ${_authorController.text}");
      debugPrint("Category: ${_categoryController.text}");
      debugPrint("File: ${_selectedFile!.path}");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Fill all fields and choose a PDF file")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin - Upload Book"),
        backgroundColor: Colors.indigo.shade900,
        elevation: 6,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 12,
            shadowColor: Colors.indigo.shade200,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(28.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "📖 Upload New Book",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Title
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: "Book Title",
                        prefixIcon: Icon(Icons.book),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                      value!.isEmpty ? "Enter book title" : null,
                    ),
                    const SizedBox(height: 18),

                    // Author
                    TextFormField(
                      controller: _authorController,
                      decoration: const InputDecoration(
                        labelText: "Author",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                      value!.isEmpty ? "Enter author name" : null,
                    ),
                    const SizedBox(height: 18),

                    // Category
                    TextFormField(
                      controller: _categoryController,
                      decoration: const InputDecoration(
                        labelText: "Category",
                        prefixIcon: Icon(Icons.category),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                      value!.isEmpty ? "Enter book category" : null,
                    ),
                    const SizedBox(height: 24),

                    // File Picker
                    OutlinedButton.icon(
                      onPressed: _pickFile,
                      icon: const Icon(Icons.upload_file),
                      label: Text(
                        _selectedFile == null
                            ? "Choose PDF File"
                            : "Selected: ${_selectedFile!.name}",
                        overflow: TextOverflow.ellipsis,
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 55),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Upload Button
                    ElevatedButton.icon(
                      onPressed: _uploadBook,
                      icon: const Icon(Icons.cloud_upload),
                      label: const Text(
                        "Upload Book",
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 55),
                        backgroundColor: Colors.indigo.shade900,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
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
