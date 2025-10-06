import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../utils/cons.dart';
import '../card/categories_card.dart';
import '../model/categoriesdata.dart';
import '../service/clothesapi.dart';

class Categories_Screen extends StatefulWidget {
  const Categories_Screen({super.key});

  @override
  State<Categories_Screen> createState() => _Categories_ScreenState();
}

class _Categories_ScreenState extends State<Categories_Screen> {
  List<Categoriesdata> categoriesList = [];
  TextEditingController nameContl = TextEditingController();
  TextEditingController imageContl = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    final response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/categories/"),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        categoriesList = List<Categoriesdata>.from(
          data.map((e) => Categoriesdata.fromJson(e)),
        );
      });
    } else {
      logger.t('Failed to load categories: ${response.statusCode}');
    }
  }

  Future<void> updatecategories({required int cid}) async {
    final categoryData = {"name": nameContl.text, "image": imageContl.text};

    final response = await http.put(
      Uri.parse('https://api.escuelajs.co/api/v1/categories/$cid'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(categoryData),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      logger.e("Update Successful");
      fetchCategories();
    } else {
      logger.t('Update failed: ${response.body}');
    }
  }

  Future<void> deleteCategory(int categoryId) async {
    final url = 'https://api.escuelajs.co/api/v1/categories/$categoryId';
    final response = await http.delete(Uri.parse(url));

    if (response.statusCode == 200 || response.statusCode == 204) {
      logger.e("Deleted Successfully");
      fetchCategories();
    } else {
      logger.t('Delete failed: ${response.body}');
    }
  }

  void showEditDialog(Categoriesdata category) {
    nameContl.text = category.name ?? '';
    imageContl.text = category.image ?? '';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Category'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameContl,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              TextFormField(
                controller: imageContl,
                decoration: InputDecoration(labelText: 'Image URL'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await updatecategories(cid: category.id ?? 0);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: categoriesList.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: categoriesList.length,
              itemBuilder: (context, index) {
                final category = categoriesList[index];
                return Column(
                  children: [
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Clothesapi(pid: category.id),
                        ),
                      ),
                      onLongPress: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Text('Confirm Delete'),
                              content: Text('Delete this category?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    Navigator.pop(context);
                                    await deleteCategory(category.id ?? 0);
                                  },
                                  child: Text('Delete'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: CategoriesCard(
                        product: category,
                        onEdit: () => showEditDialog(category),
                        onDelete: () => deleteCategory(category.id ?? 0),
                      )
                ),

                  ],
                );
              },
            ),
    );
  }
}