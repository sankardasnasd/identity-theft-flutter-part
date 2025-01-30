import 'dart:convert';
import 'package:cybercrime/addpost.dart';
import 'package:cybercrime/home.dart';
import 'package:cybercrime/viewcomment.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const ViewOwnPost());
}

class ViewOwnPost extends StatelessWidget {
  const ViewOwnPost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: MaterialApp(
        title: 'Flutter demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const myviewOwnPostPage(),
      ),
    );
  }
}

class myviewOwnPostPage extends StatefulWidget {
  const myviewOwnPostPage({Key? key}) : super(key: key);

  @override
  State<myviewOwnPostPage> createState() => _myviewOwnPostPageState();
}

class _myviewOwnPostPageState extends State<myviewOwnPostPage> {
  _myviewOwnPostPageState() {
    ViewOwnPost();
  }

  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> photo_ = <String>[];
  List<String> desc_ = <String>[];
  List<String> name_ = <String>[];
  List<String> post_ = <String>[];

  Future<void> ViewOwnPost() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> photo = <String>[];
    List<String> desc = <String>[];
    List<String> post = <String>[];
    List<String> name = <String>[];
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/user_viewownpost/';
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];
      var arr = jsondata["data"];
      print(arr.length);
      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date']);
        desc.add(arr[i]['caption']);
        name.add(arr[i]['name']);
        post.add(sh.getString("img_url").toString() + arr[i]['post']);
        photo.add(sh.getString("img_url").toString() + arr[i]['image']);
      }
      setState(() {
        id_ = id;
        date_ = date;
        desc_ = desc;
        photo_ = photo;
        post_ = post;
        name_ = name;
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
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => HomeNewPage(title: 'home')),
              );
            },
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text("Post"),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/cbc.jpg'),
              // Replace with your background image path
              fit: BoxFit.cover,
            ),
          ),

          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: id_.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                onLongPress: () {
                  print("long press" + index.toString());
                },
                title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: Card(
                      elevation: 8,
                      margin: EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            40), // Set the desired corner radius for the Card
                      ),
                      child: InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => Image.network(post_[index]),
                          );
                        },
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                              height: 250, // Set the desired image height
                              width: 250, // Set the desired image width
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                // Apply rounded corners to the image
                                child: Image(
                                  image: NetworkImage(post_[index], scale: 2),
                                  fit:
                                      BoxFit.cover, // Adjust how the image fits
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(5),
                              child: Text(date_[index]),
                            ),
                            Padding(
                              padding: EdgeInsets.all(5),
                              child: Text(desc_[index]),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                SharedPreferences sh =
                                    await SharedPreferences.getInstance();
                                sh.setString("pid", id_[index]);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          MyViewCommetPage(title: 'comments'),
                                    ));
                              },
                              child: Text('Comments'),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                SharedPreferences sh =
                                    await SharedPreferences.getInstance();
                                String url = sh.getString('url').toString();
                                String lid = sh.getString('lid').toString();
                                String pid = id_[index].toString();
                                final urls = Uri.parse('$url/postremove/');
                                try {
                                  final response = await http.post(urls, body: {
                                    'lid': lid,
                                    'uid': pid,
                                  });
                                  if (response.statusCode == 200) {
                                    String status =
                                        jsonDecode(response.body)['status'];
                                    if (status == 'ok') {
                                      Fluttertoast.showToast(msg: 'Removed');
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              myviewOwnPostPage(),
                                        ),
                                      );
                                    } else {
                                      Fluttertoast.showToast(msg: 'Not Found');
                                    }
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: 'Network Error');
                                  }
                                } catch (e) {
                                  Fluttertoast.showToast(msg: e.toString());
                                }
                              },
                              child: Text("Remove"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // child: ListView.builder(
          //    physics: BouncingScrollPhysics(),
          //    // padding: EdgeInsets.all(5.0),
          //    // shrinkWrap: true,
          //    itemCount: id_.length,
          //    itemBuilder: (BuildContext context, int index) {
          //      return ListTile(
          //        onLongPress: () {
          //          print("long press" + index.toString());
          //        },
          //        title: Padding(
          //            padding: const EdgeInsets.all(8.0),
          //            child: Column(
          //              children: [
          //                Card(
          //                  child:
          //                  Row(
          //                      children: [
          //                        Column(
          //                          children: [
          //                            Image(
          //
          //                              image: NetworkImage(photo_[index]),
          //                              height: 300,
          //                              width: 280,
          //
          //                            ),
          //
          //                            Padding(
          //                              padding: EdgeInsets.all(5),
          //                              child: Text(date_[index]),
          //                            ),
          //
          //
          //                            Padding(
          //                              padding: EdgeInsets.all(5),
          //                              child: Text(desc_[index]),
          //                            ),
          //
          //
          //
          //
          //
          //                            ElevatedButton(onPressed: () async{
          //                              SharedPreferences sh=await SharedPreferences.getInstance();
          //                              sh.setString("postid",id_[index] );
          //                              Navigator.push(context, MaterialPageRoute(
          //                                builder: (context) => MyOwnViewCommentsPage(title: "",),
          //                              )
          //                              );
          //                              },
          //
          //
          //
          //                                child:
          //                                Text('comments')
          //                            ),
          //
          //
          //                            ElevatedButton(
          //                              onPressed: () async {
          //
          //                                SharedPreferences sh = await SharedPreferences.getInstance();
          //                                String url = sh.getString('url').toString();
          //                                String lid = sh.getString('lid').toString();
          //                                // String sid = sh.getString('rid').toString();
          //                                String pid = id_[index].toString();
          //
          //                                final urls = Uri.parse('$url/delete_post/');
          //                                try {
          //                                  final response = await http.post(urls, body: {
          //                                    'lid':lid,
          //                                    'pid':pid,
          //
          //
          //                                  });
          //                                  if (response.statusCode == 200) {
          //                                    String status = jsonDecode(response.body)['status'];
          //                                    if (status=='ok') {
          //                                      Fluttertoast.showToast(msg: 'Removed');
          //
          //                                      Navigator.push(context, MaterialPageRoute(
          //
          //                                        builder: (context) => MyHomePage(title: "home",),));
          //                                    }else {
          //                                      Fluttertoast.showToast(msg: 'Not Found');
          //                                    }
          //                                  }
          //                                  else {
          //                                    Fluttertoast.showToast(msg: 'Network Error');
          //                                  }
          //                                }
          //                                catch (e){
          //                                  Fluttertoast.showToast(msg: e.toString());
          //                                }
          //                              },
          //                              child: Text("Removed"),
          //                            ),
          //
          //
          //                          ],
          //                        ),
          //
          //                      ]
          //                  ),
          //
          //                  elevation: 8,
          //                  margin: EdgeInsets.all(10),
          //                ),
          //              ],
          //            )),
          //      );
          //    },
          //  ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => MyAddpostPage(title: 'home')));
          },
          child: Icon(Icons.plus_one),
        ),
      ),
    );
  }
}
