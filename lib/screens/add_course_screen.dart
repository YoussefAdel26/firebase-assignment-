import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddCourseScreen extends StatefulWidget {
  @override
  State<AddCourseScreen> createState() => _AddCourseScreenState();
}

class _AddCourseScreenState extends State<AddCourseScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  bool isLoading = false;
  String? error;

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> _addCourse() async {
    final name = nameController.text.trim();
    final description = descriptionController.text.trim();

    if (name.isEmpty || description.isEmpty) {
      setState(() {
        error = "All fields are required";
      });
      return;
    }

    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      await _db.collection("courses").add({
        "name": name,
        "description": description,
        "createdAt": FieldValue.serverTimestamp(),
      });

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Course added successfully")),
      );

      nameController.clear();
      descriptionController.clear();
      
      // Navigate back to the previous screen (HomeScreen)
      Navigator.pop(context); 

    } catch (e) {
      setState(() {
        isLoading = false;
        error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Course")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Course Name"),
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: "Description"),
            ),
            SizedBox(height: 20),
            if (error != null)
              Text(error!, style: TextStyle(color: Colors.red)),
            isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _addCourse,
                    child: Text("Add Course"),
                  ),
          ],
        ),
      ),
    );
  }
}