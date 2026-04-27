// import 'package:clinicpharma/homenew.dart';
import 'package:cybercrime/home.dart';
import 'package:easy_search_bar/easy_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

// import 'package:http/http.dart' as http;
import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

import 'sendcomplaint.dart';

void main() {
  runApp(const ViewReply());
}

class ViewReply extends StatelessWidget {
  const ViewReply({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Reply',
      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const Myotheruserandsendrequestpage(title: 'View Reply'),
    );
  }
}

class Myotheruserandsendrequestpage extends StatefulWidget {
  const Myotheruserandsendrequestpage({super.key, required this.title});

  final String title;

  @override
  State<Myotheruserandsendrequestpage> createState() =>
      _MyotheruserandsendrequestpageState();
}

class _MyotheruserandsendrequestpageState
    extends State<Myotheruserandsendrequestpage> {
  _MyotheruserandsendrequestpageState() {
    viewreply();
  }

  List<String> id_ = <String>[];
  List<String> name_ = <String>[];

  List<String> image_ = <String>[];
  List<String> gender_ = <String>[];

  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> name = <String>[];
    List<String> image = <String>[];
    List<String> gender = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/user_viewothersusers/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        name.add(arr[i]['name']);
        image.add(sh.getString('img_url').toString() + arr[i]['image']);
        gender.add(arr[i]['gender']);
      }

      setState(() {
        id_ = id;
        name_ = name;
        image_ = image;
        gender_ = gender;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeNewPage(title: ''),
            ));
        return false;
      },
      child: Scaffold(
        appBar: EasySearchBar(
            titleTextStyle:  TextStyle(color:Colors.white),
            title: Text('Search'),
            onSearch: (p0) async {
              print("hello" + p0);
              List<String> id = <String>[];
              List<String> name = <String>[];
              List<String> image = <String>[];
              List<String> gender = <String>[];

              try {
                SharedPreferences sh = await SharedPreferences.getInstance();
                String urls = sh.getString('url').toString();
                String lid = sh.getString('lid').toString();
                String url = '$urls/user_viewothersusers_post/';

                var data = await http.post(Uri.parse(url), body: {
                  'lid': lid,
                  'name': p0,
                });
                var jsondata = json.decode(data.body);
                String statuss = jsondata['status'];

                var arr = jsondata["data"];

                print(arr.length);

                for (int i = 0; i < arr.length; i++) {
                  id.add(arr[i]['id'].toString());
                  name.add(arr[i]['name']);
                  image.add(
                      sh.getString('img_url').toString() + arr[i]['image']);
                  gender.add(arr[i]['gender']);
                }

                setState(() {
                  id_ = id;
                  name_ = name;
                  image_ = image;
                  gender_ = gender;
                });

                print(statuss);
              } catch (e) {
                print("Error ------------------- " + e.toString());
                //there is error during converting file image to base64 encoding.
              }
            }),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          // padding: EdgeInsets.all(5.0),
          // shrinkWrap: true,
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
                padding: const EdgeInsets.all(0.7),
                child: Card(
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(5),
                                  child: CircleAvatar(
                                    backgroundImage:
                                        NetworkImage(image_[index]),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(5),
                                  child: Text(name_[index]),
                                ),
                              ],
                            ),
                          ],
                        ),
                        ElevatedButton(
                            onPressed: () async {
                              SharedPreferences sh =
                                  await SharedPreferences.getInstance();
                              String url = sh.getString('url').toString();
                              String lid = sh.getString('lid').toString();

                              final urls =
                                  Uri.parse('$url/user_sendfriendrequest/');
                              try {
                                final response = await http.post(urls, body: {
                                  'lid': lid,
                                  'uid': id_[index],
                                });
                                if (response.statusCode == 200) {
                                  String status =
                                      jsonDecode(response.body)['status'];
                                  if (status == 'ok') {
                                    Fluttertoast.showToast(msg: "Requested");

                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              Myotheruserandsendrequestpage(
                                                  title: ''),
                                        ));
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: 'already requested');
                                  }
                                } else {
                                  Fluttertoast.showToast(msg: 'Network Error');
                                }
                              } catch (e) {
                                Fluttertoast.showToast(msg: e.toString());
                              }
                            },
                            child: Text('Follow'))
                      ]),
                  elevation: 8,
                  margin: EdgeInsets.all(10),
                ));
          },
        ),
        // floatingActionButton: FloatingActionButton(onPressed: () {
        //
        //   Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => MySendComplaint()));
        //
        // },
        //   child: Icon(Icons.plus_one),
        // ),
      ),
    );
  }
}
