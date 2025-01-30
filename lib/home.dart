import 'package:cybercrime/chatbot.dart';
import 'package:cybercrime/sendcommentreply.dart';
import 'package:cybercrime/uerviewownpost.dart';
import 'package:cybercrime/user_review.dart';
import 'package:cybercrime/view_complaintp.dart';
import 'package:cybercrime/view_prof_new.dart';
import 'package:cybercrime/viewapprovedrequest.dart';
import 'package:cybercrime/viewcomment.dart';
import 'package:cybercrime/viewfriendlist.dart';
import 'package:cybercrime/viewfriendrequestandaccept.dart';
import 'package:cybercrime/viewnotification.dart';
import 'package:cybercrime/viewotheruserandsendrequest.dart';
import 'package:cybercrime/viewpost.dart';
import 'package:cybercrime/viewprofile.dart';
import 'package:cybercrime/viewprofilenew.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'Loginmain.dart';
import 'addpost.dart';
import 'changepassword.dart';
import 'chatfromfriends.dart';
import 'login.dart';
import 'sendcomplaint.dart';

import 'viewreply.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const HomeNew());
}

class HomeNew extends StatelessWidget {
  const HomeNew({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home',
      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const HomeNewPage(title: 'Home'),
    );
  }
}

class HomeNewPage extends StatefulWidget {
  const HomeNewPage({super.key, required this.title});

  final String title;

  @override
  State<HomeNewPage> createState() => _HomeNewPageState();
}

class _HomeNewPageState extends State<HomeNewPage> {
  _HomeNewPageState() {
    viewreply();
    _send_data2();
    a();
  }

  List<String> id_ = <String>[];
  List<String> name_ = <String>[];

  List<String> image_ = <String>[];
  List<String> post_ = <String>[];
  List<String> date_ = <String>[];
  List<String> liked_ = <String>[];
  List<String> likes_ = <String>[];

  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> name = <String>[];
    List<String> image = <String>[];
    List<String> post = <String>[];
    List<String> date = <String>[];
    List<String> liked = <String>[];
    List<String> likes = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/user_viewotherspost/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        name.add(arr[i]['name']);
        image.add(sh.getString('img_url').toString() + arr[i]['image']);
        post.add(sh.getString('img_url').toString() + arr[i]['post']);
        date.add(arr[i]['date']);
        liked.add(arr[i]['liked']);
        likes.add(arr[i]['likes']);
      }

      setState(() {
        id_ = id;
        name_ = name;
        image_ = image;
        post_ = post;
        date_ = date;
        liked_ = liked;
        likes_ = likes;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
    }
  }

  String uname_ = "";
  String email_ = "";
  String uphoto_ = "";

  a() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String name = sh.getString('name').toString();
    String email = sh.getString('email').toString();
    String photo = sh.getString('photo').toString();

    setState(() {
      uname_ = name;
      email_ = email;
      uphoto_ = photo;
    });
  }

  TextEditingController unameController = new TextEditingController();
  TextEditingController passController = new TextEditingController();


  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Are you sure?'),
          content: Text('Do you want to log out?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Add your logout logic here (e.g., clearing user session or navigating)
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => login_new_full(),
                    ));                // Here you can navigate to the login screen or perform other logout tasks
              },
              child: Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            "NextGen",
            style: TextStyle(color: Colors.black),
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(Icons.logout, color: Colors.black),
              onPressed: () {
                _showLogoutDialog(context); // Show the logout confirmation dialog
              },
            ),
          ],
        ),
        body:
        ListView.builder(

          physics: BouncingScrollPhysics(),
          // padding: EdgeInsets.all(5.0),
          // shrinkWrap: true,
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
                padding: const EdgeInsets.all(0.7),

                child: Card(
                  child: Column(

                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.all(4),
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage(image_[index]),
                                ),
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(0),
                                    child: Text(name_[index]),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(0),
                                    child: Text(date_[index]),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.all(5),
                            child: Image.network(
                              post_[index],
                              errorBuilder: (context, error, stackTrace) =>
                                  Image.asset('assets/post.jpg'),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(5),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: liked_[index] == 'yes'
                                      ? Icon(
                                          Icons.thumb_up,
                                          color: Colors.blue,
                                        )
                                      : Icon(
                                          Icons.thumb_up_alt_outlined,
                                        ),
                                  onPressed: () async {
                                    SharedPreferences sh =
                                        await SharedPreferences.getInstance();
                                    String url = sh.getString('url').toString();
                                    String lid = sh.getString('lid').toString();

                                    final urls = Uri.parse('$url/likes/');
                                    try {
                                      final response =
                                          await http.post(urls, body: {
                                        'lid': lid,
                                        'pid': id_[index],
                                      });
                                      if (response.statusCode == 200) {
                                        String status =
                                            jsonDecode(response.body)['status'];
                                        if (status == 'ok') {
                                          viewreply();
                                        } else {
                                          Fluttertoast.showToast(
                                              msg: 'Network Error');
                                        }
                                      }
                                    } catch (e) {
                                      Fluttertoast.showToast(msg: e.toString());
                                    }
                                  },
                                ),
                                Text(likes_[index]),
                                IconButton(
                                  icon: Icon(
                                    Icons.comment,
                                  ),
                                  onPressed: () async {
                                    SharedPreferences sh =
                                        await SharedPreferences.getInstance();
                                    sh.setString("pid", id_[index]);
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              MyViewCommetPage(
                                                  title: 'comments'),
                                        ));
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  elevation: 8,
                  margin: EdgeInsets.all(10),
                ));

          },
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 18, 82, 98),
                ),
                child: Column(children: [
                  CircleAvatar(
                      radius: 29, backgroundImage: NetworkImage(pphoto_)),
                  Text(pname_, style: TextStyle(color: Colors.white)),
                  Text(email_, style: TextStyle(color: Colors.white)),
                ]),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeNew(),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.contact_page_outlined),
                title: const Text('  Profile '),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => userProfile_new1(
                          title: '',
                        ),
                      ));
                },
              ),   ListTile(
                leading: Icon(Icons.note_alt_rounded),
                title: const Text('  Chatbot '),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatBotApp(),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.password),
                title: const Text(' change password '),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Mychangepasswordpage(
                          title: "",
                        ),
                      ));
                },
              ),

              ListTile(
                leading: Icon(Icons.post_add),
                title: const Text('My Post'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => myviewOwnPostPage(),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.people_alt_outlined),
                title: const Text('Search user'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Myotheruserandsendrequestpage(
                          title: " ",
                        ),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.post_add),
                title: const Text('Others post'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyviewotherspostPage(
                          title: " Post",
                        ),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.add_alert),
                title: const Text('Notification'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Viewnotification(
                          title: "Notification",
                        ),
                      ));
                },
              ),

              // ListTile(
              //   leading: Icon(Icons.medical_services_outlined),
              //   title: const Text(' View approved request '),
              //   onTap: () {
              //     Navigator.pop(context);
              //     Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => MyApprovedrequestPage(
              //             title: "Test Details",
              //           ),
              //         ));
              //   },
              // ),
              ListTile(
                leading: Icon(Icons.request_page),
                title: const Text('Friend Request'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyViewfriendrequestandAcceptPage(
                          title: "",
                        ),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.list_alt_outlined),
                title: const Text('View friend list'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyFriendlistpage(
                          title: "Medicine Order Details",
                        ),
                      ));
                },
              ),
              // ListTile(
              //   leading: Icon(Icons.shopping_cart_sharp),
              //   title: const Text(' View comment and reply'),
              //   onTap: () {
              //     Navigator.pop(context);
              //     Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => MysendcommentandreplyPage(
              //             title: '',
              //           ),
              //         ));
              //   },
              // ),
              // ListTile(
              //   leading: Icon(Icons.feed_outlined),
              //   title: const Text('view comment '),
              //   onTap: () {
              //     Navigator.pop(context);
              //     Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => Viewreplypage(
              //             title: "View Complaint",
              //           ),
              //         ));
              //   },
              // ),
              // ListTile(
              //   leading: Icon(Icons.change_circle),
              //   title: const Text(' send complaint  '),
              //   onTap: () {
              //     Navigator.pop(context);
              //     Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => UserSendComplaint(
              //             title: "Change Password",
              //           ),
              //         ));
              //   },
              // ),
              ListTile(
                leading: Icon(Icons.comment),
                title: const Text('complaint'),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => view_complaint(
                          title: '',
                        ),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.star),
                title: const Text('Review And Rating'),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyReviewPageIns(
                          title: 'Review',
                        ),
                      ));
                },
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => login_new_full(),
                      ));
                },
              ),
            ],
          ),
        ),

        bottomNavigationBar: BottomNavigationBar(
          onTap: (index) {
            switch (index) {
              case 0:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeNewPage(title: '',)),
                );
                break;
              case 1:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => myviewOwnPostPage()),
                );
                break;
              case 2:
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => userProfile_new1(title: '',)),
                );
                break;
            }
          },
          items: const <BottomNavigationBarItem>[

            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add),
              label: 'Post',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.black,
        ),

      ),
    );
  }

  void _send_data() async {
    String uname = unameController.text;
    String password = passController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/myapp/user_loginpost/');
    try {
      final response = await http.post(urls, body: {
        'name': uname,
        'password': password,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String lid = jsonDecode(response.body)['lid'];
          sh.setString("lid", lid);
          // Navigator.push(context, MaterialPageRoute(
          //   builder: (context) => MyHomePage(title: "Home"),));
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

  String pname_ = "";
  String dob_ = "";
  String gender_ = "";
  String pemail_ = "";
  String phone_ = "";
  String place_ = "";
  String ppost_ = "";
  String pin_ = "";
  String pphoto_ = "";

  void _send_data2() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/user_viewprofile/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String pname = jsonDecode(response.body)['name'];
          String dob = jsonDecode(response.body)['dob'].toString();
          String gender = jsonDecode(response.body)['gender'];
          String email = jsonDecode(response.body)['email'];
          String phone = jsonDecode(response.body)['phone'].toString();
          String place = jsonDecode(response.body)['place'];
          String ppost = jsonDecode(response.body)['post'];
          String pin = jsonDecode(response.body)['pin'].toString();
          String pimage = sh.getString("img_url").toString() +
              jsonDecode(response.body)['image'];

          setState(() {
            pname_ = pname;
            dob_ = dob;
            gender_ = gender;
            email_ = email;
            phone_ = phone;
            place_ = place;
            ppost_ = ppost;
            pin_ = pin;
            pphoto_ = pimage;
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
