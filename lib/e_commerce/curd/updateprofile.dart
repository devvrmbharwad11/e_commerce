import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../utils/cons.dart';
import '../model/profiledata.dart';

class UpdateProfile extends StatefulWidget {
  final Profiledata modl;
  const UpdateProfile({super.key, required this.modl});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  final TextEditingController namecontl = TextEditingController();
  final TextEditingController emailcontrol = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  Future<void> updateprofile() async {
    setState(() => isLoading = true);

    final data = {"name": namecontl.text, "email": emailcontrol.text};

    final url = 'https://api.escuelajs.co/api/v1/users/${widget.modl.id}';

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.e("✅ Success ------------------------>> ${response.body}");
        Navigator.pop(context, true);
      } else {
        logger.t('❌ Failed to update: ${response.body}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Update failed: ${response.body}')),
        );
      }
    } catch (e) {
      logger.e("Error: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    namecontl.text = widget.modl.name ?? '';
    emailcontrol.text = widget.modl.email ?? '';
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
                controller: namecontl,
                validator: (value) => value!.isEmpty ? 'Enter name' : null,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextFormField(
                controller: emailcontrol,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Enter valid email';
                  }
                  return null;
                },
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          updateprofile();
                        }
                      },
                      child: const Text('Update'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}