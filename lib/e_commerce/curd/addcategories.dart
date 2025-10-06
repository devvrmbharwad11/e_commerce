import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../utils/cons.dart';

class Addcategories extends StatefulWidget {
  const Addcategories({super.key});

  @override
  State<Addcategories> createState() => _AddcategoriesState();
}

class _AddcategoriesState extends State<Addcategories> {
  TextEditingController nameContrl = TextEditingController();
  TextEditingController ImageContrl = TextEditingController();

  Future<void> AddCategories() async {
    final response = await http.post(
      Uri.parse('https://api.escuelajs.co/api/v1/categories/'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": nameContrl.text,
        "image": ImageContrl.text,
      }),
    );

    if (response.statusCode == 201) {
      logger.e("Category Added Successfully");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Category Added")),
      );
      nameContrl.clear();
      ImageContrl.clear();
    } else {
      logger.t('Failed to add category: ${response.body}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Category")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: nameContrl,
              decoration: InputDecoration(labelText: 'Enter Category Name'),
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: ImageContrl,
              decoration: InputDecoration(labelText: "Enter Image URL"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: AddCategories,
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}