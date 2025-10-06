import 'dart:convert';
import 'package:e_shopp/e_commerce/model/profiledata.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../curd/update_user.dart';
import 'login_screen.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({Key? key}) : super(key: key);

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  Profiledata? profile;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken == null) {
      print('No access token found');
      setState(() => isLoading = false);
      return;
    }

    final response = await http.get(
      Uri.parse('https://api.escuelajs.co/api/v1/auth/profile'),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        profile = Profiledata.fromJson(jsonData);
        isLoading = false;
      });
    } else {
      print('Failed To load Profile: ${response.statusCode}');
      setState(() => isLoading = false);
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (profile == null) {
      return Scaffold(body: Center(child: Text("No profile data found.")));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: logout),
        ],
      ),
      body: Center(
        child: Card(
          elevation: 4,
          margin: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Container(
              width: 350,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UpdateUser(userid: profile!),
                      ),
                    ),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage:
                              (profile!.avatar != null &&
                                  profile!.avatar.isNotEmpty)
                              ? NetworkImage(profile!.avatar)
                              : AssetImage("assets/images/default_avatar.png")
                                    as ImageProvider,
                        ),
                        Positioned(
                          bottom: 0,
                          left: 1,
                          right: 1,
                          child: Icon(Icons.camera_alt),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    profile!.name ?? "Unknown User",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text("Email: ${profile!.email ?? ""}"),
                  Text("Role: ${profile!.role ?? ""}"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}