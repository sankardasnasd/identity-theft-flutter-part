import 'package:cybercrime/Edit_profile_new.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart'; // Added this
import 'home.dart';

class userProfile_new1 extends StatefulWidget {
  const userProfile_new1({super.key, required this.title});
  final String title;

  @override
  State<userProfile_new1> createState() => _userProfile_new1State();
}

class _userProfile_new1State extends State<userProfile_new1> {
  @override
  void initState() {
    super.initState();
    senddata();
  }

  String name_ = "";
  String email_ = "";
  String phone_ = "";
  String place_ = "";
  String post_ = "";
  String pin_ = "";
  String photo_ = "";

  void senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/user_viewprofile/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            name_ = data['name'];
            email_ = data['email'];
            phone_ = data['phone'].toString();
            place_ = data['place'];
            post_ = data['post'];
            pin_ = data['pin'].toString();
            photo_ = sh.getString("img_url").toString() + data['image'];
          });
        }
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeNewPage(title: '')));
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              // Header Background Image with Caching
              SizedBox(
                height: 280,
                width: double.infinity,
                child: photo_.isEmpty
                    ? Container(color: Colors.grey)
                    : CachedNetworkImage(
                  imageUrl: photo_,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(16.0, 240.0, 16.0, 16.0),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.0),
                          margin: EdgeInsets.only(top: 16.0),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(left: 110.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        name_,
                                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    CircleAvatar(
                                      backgroundColor: Colors.blueAccent,
                                      child: IconButton(
                                          onPressed: () {
                                            Navigator.push(context, MaterialPageRoute(builder: (context) => UserEditProfile(title: '')));
                                          },
                                          icon: Icon(Icons.edit_outlined, color: Colors.white, size: 18)),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: 30.0),
                            ],
                          ),
                        ),
                        // Small Profile Square with Caching
                        Container(
                          height: 90,
                          width: 90,
                          margin: EdgeInsets.only(left: 20.0),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.0),
                              color: Colors.white,
                              boxShadow: [BoxShadow(blurRadius: 5, color: Colors.black26)]
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.0),
                            child: photo_.isEmpty
                                ? Icon(Icons.person, size: 50)
                                : CachedNetworkImage(
                              imageUrl: photo_,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => CircularProgressIndicator(),
                              errorWidget: (context, url, error) => Icon(Icons.error),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),
                    // Info Section
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text('Email'),
                            subtitle: Text(email_),
                            leading: Icon(Icons.mail_outline, color: Colors.blue),
                          ),
                          ListTile(
                            title: Text("Phone"),
                            subtitle: Text(phone_),
                            leading: Icon(Icons.phone, color: Colors.green),
                          ),
                          ListTile(
                            title: Text('Address'),
                            subtitle: Text('$place_, $post_\nPIN: $pin_'),
                            leading: Icon(Icons.location_city, color: Colors.orange),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              // Back Button
              Positioned(
                top: 50,
                left: 20,
                child: IconButton(
                  icon: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}