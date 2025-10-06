import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../utils/cons.dart';
import '../card/product_cards.dart';
import '../curd/addProduct.dart';
import '../curd/addcategories.dart';
import '../model/productdata.dart';
import '../service/productapi.dart';

class ProductsHome extends StatefulWidget {
  const ProductsHome({super.key});

  @override
  State<ProductsHome> createState() => _ProductsHomeState();
}

class _ProductsHomeState extends State<ProductsHome> {
  List<Productdata> products = [];

  int offset = 0;
  int limit = 10;
  ScrollController _controller = ScrollController();
  bool isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    fetchProducts();
    _controller.addListener(_scrollListener);
  }

  Future<void> fetchProducts() async {
    if (isLoadingMore) return;

    setState(() {
      isLoadingMore = true;
    });

    final response = await http.get(
      Uri.parse(
        "https://api.escuelajs.co/api/v1/products?offset=$offset&limit=$limit",
      ),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      setState(() {
        products.addAll(
          List<Productdata>.from(data.map((e) => Productdata.fromJson(e))),
        );
      });
    } else {
      print('Failed to load products');
    }

    setState(() {
      isLoadingMore = false;
    });
  }

  void _scrollListener() {
    if (_controller.offset >= _controller.position.maxScrollExtent &&
        !_controller.position.outOfRange) {
      setState(() {
        offset = products.length;
      });

      fetchProducts();
      logger.t("Reached the bottom");
    }
    if (_controller.offset <= _controller.position.minScrollExtent &&
        !_controller.position.outOfRange) {
      logger.t("Reached the top");
    }
  }

  Future<void> deleteproducts(int pId, int index) async {
    final url = 'https://api.escuelajs.co/api/v1/products/$pId';

    final response = await http.delete(Uri.parse(url));

    if (response.statusCode == 200 || response.statusCode == 201) {
      setState(() {
        products.removeAt(index);
      });
      Navigator.pop(context);
      logger.e(
        "Deleted Successfully ------------------------>> ${response.body}",
      );
    } else {
      logger.t('Delete failed  ${response.body}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('e shopp'),
        backgroundColor: Colors.black45,

        actions: [],
        titleSpacing: 50,
      ),
      body: products.isEmpty
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              controller: _controller,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 10,
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                mainAxisSpacing: 20,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Productapi(productid: products[index].id),
                    ),
                  ),
                  onLongPress: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Confirm Delete'),
                          content: Text(
                            'Are you sure you want to delete this product?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () async {
                                await deleteproducts(
                                  products[index].id!,
                                  index,
                                );
                              },
                              child: const Text('OK'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: ProductCards(p: products[index]),
                );
              },
            ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "btn1", //
            backgroundColor: Colors.blueGrey,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Addcategories()),
              );
            },
            child: Icon(Icons.add_a_photo),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: "btn2",
            backgroundColor: Colors.deepPurple,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddProduct()),
              );
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}