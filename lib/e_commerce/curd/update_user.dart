import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../utils/cons.dart';
import '../Screeen/product_screen.dart';
import '../model/profiledata.dart';

class UpdateUser extends StatefulWidget {
  final Profiledata userid;

  UpdateUser({super.key, required this.userid});

  @override
  State<UpdateUser> createState() => _UpdateUserState();
}

class _UpdateUserState extends State<UpdateUser> {
  final TextEditingController emailContlr = TextEditingController();
  final TextEditingController nameContlr = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isSuccess = false;

  Future<void> updateUser() async {
    setState(() => isLoading = true);

    final user = {
      "email": emailContlr.text,
      "name": nameContlr.text,
    };

    final url = 'https://api.escuelajs.co/api/v1/users/${widget.userid.id!}';

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(user),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.i("✅ Success: ${response.body}");
        isSuccess = true;
      } else {
        logger.e('❌ Failed to update: ${response.body}');
        isSuccess = false;
      }
    } catch (e) {
      logger.e("Error: $e");
      isSuccess = false;
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    // Pre-fill form fields
    emailContlr.text = widget.userid.email ?? "";
    nameContlr.text = widget.userid.name ?? "";
  }

  void _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      await updateUser();

      if (isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully ✅')),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ProductsHome()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Update failed ❌')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailContlr,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) =>
                value!.isEmpty ? "Email cannot be empty" : null,
              ),
              TextFormField(
                controller: nameContlr,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) =>
                value!.isEmpty ? "Name cannot be empty" : null,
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