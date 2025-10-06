import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../utils/cons.dart';
import '../Screeen/product_screen.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController userTitle = TextEditingController();
  TextEditingController userPrice = TextEditingController();
  TextEditingController userDescription = TextEditingController();
  TextEditingController userCategoryId = TextEditingController();
  TextEditingController userImage = TextEditingController();

  Future<void> addProduct() async {
    final response = await http.post(
      Uri.parse('https://api.escuelajs.co/api/v1/products/'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": userTitle.text,
        "price": int.tryParse(userPrice.text) ?? 0,
        "description": userDescription.text,
        "categoryId": int.tryParse(userCategoryId.text) ?? 1,
        "images": [userImage.text],
      }),
    );

    if (response.statusCode == 201) {
      logger.e("Product added successfully");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Product added successfully")),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ProductsHome()),
      );
    } else {
      logger.t('Failed to add: ${response.body}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to add product")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: userTitle,
                decoration: InputDecoration(labelText: 'Enter title'),
                validator: (value) => value == null || value.isEmpty ? 'Enter title' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: userPrice,
                decoration: InputDecoration(labelText: 'Enter price'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Enter price' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: userDescription,
                decoration: InputDecoration(labelText: 'Enter description'),
                validator: (value) => value == null || value.isEmpty ? 'Enter description' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: userCategoryId,
                decoration: InputDecoration(labelText: 'Enter categoryId'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Enter category ID' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: userImage,
                decoration: InputDecoration(labelText: 'Enter image link'),
                validator: (value) => value == null || value.isEmpty ? 'Enter image link' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    addProduct();
                  }
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}