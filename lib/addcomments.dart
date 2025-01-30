import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyCommentPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyCommentPage extends StatefulWidget {
  const MyCommentPage({super.key, required this.title});

  final String title;

  @override
  State<MyCommentPage> createState() => _MyCommentPageState();
}

class _MyCommentPageState extends State<MyCommentPage> {
  TextEditingController commentscontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: commentscontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), hintText: 'comments'),
              ),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  onPressed: () {
                    _send_data();
                  },
                  child: Text('send'))
            ],
          ),
        ),
      ),
    );
  }

  void _send_data() async {
    String comment = commentscontroller.text;
    if (comment.length == 0) {
      SnackBar snackdemo = SnackBar(
        content: Text('Comment is missing'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String pid = sh.getString('pid').toString();

      final urls = Uri.parse('$url/add_comment/');
      try {
        final response = await http.post(urls, body: {
          'comment': comment,
          'postid': pid,
          'lid': lid,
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
  }
}
