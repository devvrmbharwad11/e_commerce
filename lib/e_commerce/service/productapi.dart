import 'dart:convert';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:carousel_slider/carousel_slider.dart';

import '../../utils/cons.dart';
import '../curd/updateprodcuts.dart';
import '../model/productdata.dart';

class Productapi extends StatefulWidget {
  int? productid;
  Productapi({super.key, required this.productid});

  @override
  State<Productapi> createState() => _ProductapiState();
}

class _ProductapiState extends State<Productapi> {
  List<Productdata> Products1 = [];

  Future<void> fetchProductid() async {
    final response = await http.get(
      Uri.parse(
          "https://api.escuelajs.co/api/v1/products/${widget.productid}/"),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      List<dynamic> templist = [data];

      setState(() {
        Products1 = templist.map((data) => Productdata.fromJson(data)).toList();
        //Products1 = List<AllProducts>.from(data.map((e) => AllProducts.fromJson(e)));
        logger.i(Products1);
      });
    } else {
      logger.t('Failed to load products');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProductid();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Product Details'),
        ),
        body: ListView.builder(
            itemCount: Products1.length,
            itemBuilder: (context, index) {
              var product = Products1[index];
              return  InkWell(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        UpdateProducts(modl: product,)
                      )),

                  child: Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  elevation: 4,
                  child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.id!.toString(),
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Center(
                              child: CarouselSlider(
                                items: product.images!.map((imageUrl) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return Image.network(imageUrl,
                                          fit: BoxFit.cover,
                                          width: double.infinity);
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
                            Text(
                              product.title!.toString(),
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Text(
                              product.category!.name.toString(),
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Text('₹ ${product.price}'),
                            SizedBox(
                              height: 15,
                            ),
                            Text('${product.description}'),
                            SizedBox(
                              height: 15,
                            ),
                          ]))));
            }));
  }
}