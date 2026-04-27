// import 'package:clinicpharma/homenew.dart';
import 'package:cybercrime/addcomments.dart';
import 'package:cybercrime/sendcommentreply.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// import 'package:http/http.dart' as http;
import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';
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
      home: const UserSendReplyPage(title: 'View Reply'),
    );
  }
}

class UserSendReplyPage extends StatefulWidget {
  const UserSendReplyPage({super.key, required this.title});

  final String title;

  @override
  State<UserSendReplyPage> createState() => _UserSendReplyPageState();
}

class _UserSendReplyPageState extends State<UserSendReplyPage> {
  _UserSendReplyPageState() {
    viewreply();
  }

  List<String> id_ = <String>[];
  List<String> userid_ = <String>[];

  List<String> uploadpost_ = <String>[];
  List<String> comment_ = <String>[];
  List<String> date_ = <String>[];
  List<String> userphoto_ = <String>[];

  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> userid = <String>[];
    List<String> uploadpost = <String>[];
    List<String> comment = <String>[];
    List<String> date = <String>[];
    List<String> userphoto = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String cid = sh.getString('cid').toString();
      String url = '$urls/user_viewcommentsreply/';

      var data = await http.post(Uri.parse(url), body: {'cid': cid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        userid.add(arr[i]['userid']);
        uploadpost.add(arr[i]['uploadpost'].toString());
        comment.add(arr[i]['comment']);
        date.add(arr[i]['date']);
        userphoto.add(sh.getString('img_url').toString() + arr[i]['userphoto']);
      }

      setState(() {
        id_ = id;
        userid_ = userid;
        uploadpost_ = uploadpost;
        comment_ = comment;
        date_ = date;
        userphoto_ = userphoto;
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
                MaterialPageRoute(builder: (context) => HomeNewPage(title: '',)),
              );
            },
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text('reply'),
        ),
        body: Padding(
          padding: const EdgeInsets.only(bottom: 60.0),
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            // padding: EdgeInsets.all(5.0),
            // shrinkWrap: true,
            itemCount: id_.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                onLongPress: () {
                  print("long press" + index.toString());
                },
                title: Card(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(5),
                            child: CircleAvatar(
                              backgroundImage: NetworkImage(userphoto_[index]),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(5),
                            child: Text(userid_[index]),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(5),
                            child: Text(date_[index]),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(5),
                            child: Container(
                                width: 300, child: Text(comment_[index])),
                          ),
                        ],
                      ),
                    ],
                  ),
                  elevation: 8,
                  margin: EdgeInsets.all(10),
                ),
              );
            },
          ),
        ),
        floatingActionButton: Row(
          children: [
            Container(
              padding: EdgeInsets.only(
                left: 20,
              ),
              width: MediaQuery.of(context).size.width - 50,
              child: TextField(
                controller: replycontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), hintText: 'Reply'),
              ),
            ),
            Container(
              // width: MediaQuery.of(context).size.width - 100,
              child: IconButton(
                  onPressed: () => _send_data(), icon: Icon(Icons.send)),
            ),
          ],
        ),
      ),
    );
  }

  void _send_data() async {
    String reply = replycontroller.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String cid = sh.getString('cid').toString();

    final urls = Uri.parse('$url/user_addcommentreply/');
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
        'cid': cid,
        'reply': reply,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          replycontroller.text = '';
          viewreply();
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

  TextEditingController replycontroller = TextEditingController();
}
