/*
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttere1/Const.dart';
import 'package:fluttere1/e_commerce/model/productdata.dart';
import 'package:http/http.dart' as http;

class Updatecategory extends StatefulWidget {
  const Updatecategory({super.key});

  @override
  State<Updatecategory> createState() => _UpdatecategoryState();
}

class _UpdatecategoryState extends State<Updatecategory> {
  TextEditingController nameContl = TextEditingController();
  TextEditingController imageContl = TextEditingController();
  Category cid= Category();

  Future<void> updatecategories({cid}) async {
    final Category = {
      "name": nameContl.text,
      "image": imageContl.text,
    };

    final response = await http.put(
      Uri.parse('https://api.escuelajs.co/api/v1/categories/${cid}'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(Category),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      logger.e("Success ------------------------>> $response");
      Navigator.pop(context);
    } else {
      logger.t('fail to update ${response.body}');
    }
  }
  @override
  void initState() {
    if (cid != null) {
      nameContl.text = cid!.toString();
      imageContl.text = cid.image.toString();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Update Categories'),
        ),
        body: Center(
            child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: nameContl,
                decoration: InputDecoration(),
              ),
              SizedBox(
                height: 10,
              ),
              TextFormField(
                controller: imageContl,
                decoration: InputDecoration(),
              ),
              SizedBox(
                height: 10,
              ),
              ElevatedButton(onPressed: () {}, child: Text('Upadte')),
            ],
          ),
        )));
  }
}
*/
