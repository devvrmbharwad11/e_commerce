import 'package:e_shopp/e_commerce/model/productdata.dart';
import 'package:flutter/material.dart';


class ProductCards extends StatelessWidget {
  final Productdata p;

  const ProductCards({
    super.key,
    required this.p,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
              children: [

          Container(
            child: Image.network(
              p.images![0],
              height: 190,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
             Text(p.title!),
        ],

      )
    );
  }
}