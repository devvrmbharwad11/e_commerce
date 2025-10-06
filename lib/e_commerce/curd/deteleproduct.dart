import 'dart:convert';
import 'package:e_shopp/e_commerce/model/productdata.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DeleteProducts extends StatefulWidget {
  Productdata deletep = Productdata();

  DeleteProducts({super.key, required this.deletep});

  @override
  State<DeleteProducts> createState() => _DeleteProductsState();
}

class _DeleteProductsState extends State<DeleteProducts> {
  @override
  void initState() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('Delete Product'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}