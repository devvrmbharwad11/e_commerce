import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../utils/cons.dart';
import '../model/productdata.dart';

class Clothesapi extends StatefulWidget {
  var pid;
  Clothesapi({super.key, required this.pid});

  @override
  State<Clothesapi> createState() => _ClothesapiState();
}

class _ClothesapiState extends State<Clothesapi> {
  List<Productdata> product1 = [];

  Future<void> fetchCategory1() async {
    final response = await http.get(

      Uri.parse(
          "https://api.escuelajs.co/api/v1/categories/${widget.pid}/products"),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      logger.w(data);
      setState(() {
        product1 =
            List<Productdata>.from(data.map((e) => Productdata.fromJson(e)));
      });
    } else {
      logger.w('Failed to load products');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCategory1();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
          itemCount: product1.length,
          itemBuilder: (context, index) {
            var product = product1[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CarouselSlider(
                        items: product.images!.map((imageUrl) {
                          return Builder(
                            builder: (BuildContext context) {
                              return Image.network(imageUrl,
                                  fit: BoxFit.cover, width: double.infinity);
                            },
                          );
                        }).toList(),
                        options: CarouselOptions(
                          height: 400,
                          aspectRatio: 16 / 9,
                          viewportFraction: 0.8,
                          initialPage: 0,
                          enableInfiniteScroll: true,
                          reverse: false,
                          autoPlay: true,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration:
                              Duration(milliseconds: 800),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: true,
                          enlargeFactor: 0.3,
                          scrollDirection: Axis.horizontal,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      product.title!,
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text('₹${product.price}'),
                    SizedBox(height: 10),
                    Text('${product.description}'),
                    SizedBox(height: 10),
                    Text('Add on :${product.creationAt}'),
                  ],
                ),
              ),
            );
          }),
    );
  }
}