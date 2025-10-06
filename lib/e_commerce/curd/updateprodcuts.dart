import 'dart:convert';
import 'package:e_shopp/e_commerce/model/productdata.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../utils/cons.dart';
import '../Screeen/product_screen.dart';

class UpdateProducts extends StatefulWidget {
  final Productdata modl;
  UpdateProducts({super.key, required this.modl});

  @override
  State<UpdateProducts> createState() => _UpdateProductsState();
}

class _UpdateProductsState extends State<UpdateProducts> {
  final TextEditingController titleCont = TextEditingController();
  final TextEditingController priceCont = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isSuccess = false;

  Future<void> updateproducts() async {
    setState(() => isLoading = true);

    final product = {
      "title": titleCont.text,
      "price": int.tryParse(priceCont.text) ?? 0,
      /* "description": userDescription.text,
      "categoryId": int.tryParse(userCategoryId.text) ?? 0,
      "images": [userImage.text],*/
    };

    final url = 'https://api.escuelajs.co/api/v1/products/${widget.modl.id}';

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(product),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.e("✅ Success ------------------------>> ${response.body}");
        isSuccess = true;
      } else {
        logger.t('❌ Failed to update ${response.body}');
        isSuccess = false;
      }
    } catch (e) {
      logger.e("Error: $e");
      isSuccess = false;
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      await updateproducts();
      if (isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Product updated successfully.')),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ProductsHome()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('❌ Update failed.')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    titleCont.text = widget.modl.title ?? '';
    priceCont.text = widget.modl.price?.toString() ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleCont,
                validator: (value) => value!.isEmpty ? 'Enter title' : null,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextFormField(
                controller: priceCont,
                validator: (value) =>
                double.tryParse(value!) == null ? 'Enter valid price' : null,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: _submit,
                child: const Text('Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}