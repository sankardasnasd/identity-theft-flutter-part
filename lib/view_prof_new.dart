import 'package:cybercrime/Edit_profile_new.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home:  (title: 'Sent Complaint'),
    );
  }
}

class userProfile_new1 extends StatefulWidget {
  const userProfile_new1({super.key, required this.title});

  final String title;

  @override
  State<userProfile_new1> createState() => _userProfile_new1State();
}

class _userProfile_new1State extends State<userProfile_new1> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    senddata();
  }

  String name_ = "";
  String dob_ = "";
  String gender_ = "";
  String email_ = "";
  String phone_ = "";
  String place_ = "";
  String post_ = "";
  String pin_ = "";
  String photo_ = "";

  // String name='name';
  // String email='email';
  // String phone='phone';
  //
  // String image='image';
  // String place='place';
  // String post='post';

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeNewPage(
                title: '',
              ),
            ));

        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              SizedBox(
                height: 280,
                width: double.infinity,
                child: Image.network(
                  photo_,
                  fit: BoxFit.cover,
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
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => Image.network(photo_),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    margin: const EdgeInsets.only(left: 110.0),
                                    child: Row(
                                      // mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              ' $name_',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline6,
                                            ),
                                            // Text(
                                            //   '$email',
                                            //   style: Theme.of(context)
                                            //       .textTheme
                                            //       .bodyText1,
                                            // ),
                                            SizedBox(
                                              height: 40,
                                            )
                                          ],
                                        ),
                                        Spacer(),
                                        CircleAvatar(
                                          backgroundColor: Colors.blueAccent,
                                          child: IconButton(
                                              onPressed: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          UserEditProfile(
                                                        title: '',
                                                      ),
                                                    ));
                                              },
                                              icon: Icon(
                                                Icons.edit_outlined,
                                                color: Colors.white,
                                                size: 18,
                                              )),
                                        )
                                      ],
                                    )),
                                SizedBox(height: 10.0),
                                Row(
                                  children: [],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 90,
                          width: 90,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.0),
                              image: DecorationImage(
                                  image: NetworkImage(photo_),
                                  fit: BoxFit.cover)),
                          margin: EdgeInsets.only(left: 20.0),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),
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
                            leading: Icon(Icons.mail_outline),
                          ),
                          ListTile(
                            title: Text("Phone"),
                            subtitle: Text(phone_),
                            leading: Icon(Icons.phone),
                          ),
                          ListTile(
                            title: Text('Adress'),
                            subtitle:
                                Text('${place_}  \n ${post_} \n ${pin_} '),
                            leading: Icon(Icons.location_city),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                top: 60,
                left: 20,
                child: MaterialButton(
                  minWidth: 0.2,
                  elevation: 0.2,
                  color: Colors.white,
                  child: const Icon(Icons.arrow_back_ios_outlined,
                      color: Colors.indigo),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeNewPage(
                            title: '',
                          ),
                        ));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // void senddata()async{
  //
  //
  //
  //   SharedPreferences sh=await SharedPreferences.getInstance();
  //   String url=sh.getString('url').toString();
  //   String lid=sh.getString('lid').toString();
  //   final urls=Uri.parse(url+"/user_profile_new/");
  //   try{
  //     final response=await http.post(urls,body:{
  //       'lid':lid,
  //     });
  //     if (response.statusCode == 200) {
  //       String status = jsonDecode(response.body)['status'];
  //       if (status=='ok') {
  //
  //
  //         setState(() {
  //           email=jsonDecode(response.body)['email'].toString();
  //           name=jsonDecode(response.body)['name'].toString();
  //           phone=jsonDecode(response.body)['phone'].toString();
  //
  //           post=jsonDecode(response.body)['post'].toString();
  //           place=jsonDecode(response.body)['place'].toString();
  //           image=sh.getString('imgurl2').toString()+jsonDecode(response.body)['image'];
  //
  //
  //
  //
  //
  //
  //
  //         });
  //
  //       }else {
  //         Fluttertoast.showToast(msg: 'Not Found');
  //       }
  //     }
  //     else {
  //       Fluttertoast.showToast(msg: 'Network Error');
  //     }
  //   }
  //   catch (e){
  //     Fluttertoast.showToast(msg: e.toString());
  //   }
  //
  // }

  void senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/user_viewprofile/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String name = jsonDecode(response.body)['name'];
          String dob = jsonDecode(response.body)['dob'].toString();
          String gender = jsonDecode(response.body)['gender'];
          String email = jsonDecode(response.body)['email'];
          String phone = jsonDecode(response.body)['phone'].toString();
          String place = jsonDecode(response.body)['place'];
          String post = jsonDecode(response.body)['post'];
          String pin = jsonDecode(response.body)['pin'].toString();
          String image = sh.getString("img_url").toString() +
              jsonDecode(response.body)['image'];

          setState(() {
            name_ = name;
            dob_ = dob;
            gender_ = gender;
            email_ = email;
            phone_ = phone;
            place_ = place;
            post_ = post;
            pin_ = pin;
            photo_ = image;
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}
