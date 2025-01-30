import 'package:cybercrime/view_complaintp.dart';
import 'package:cybercrime/viewreply.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'login.dart';

void main() {
  runApp(const MyChangePassword());
}

class MyChangePassword extends StatelessWidget {
  const MyChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const UserSendComplaint(title: ''),
    );
  }
}

class UserSendComplaint extends StatefulWidget {
  const UserSendComplaint({super.key, required this.title});

  final String title;

  @override
  State<UserSendComplaint> createState() => _UserSendComplaintState();
}

class _UserSendComplaintState extends State<UserSendComplaint> {
  @override
  Widget build(BuildContext context) {
    TextEditingController complaintcontroller = new TextEditingController();

    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  controller: complaintcontroller,
                  maxLines: 5,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(), label: Text("Complaint")),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  String complaint = complaintcontroller.text.toString();

                  if (complaint.length == 0) {
                    SnackBar snackdemo = SnackBar(
                      content: Text('Missing complaint'),
                      backgroundColor: Colors.green,
                      elevation: 10,
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.all(5),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(snackdemo);
                  } else {
                    SharedPreferences sh =
                        await SharedPreferences.getInstance();
                    String url = sh.getString('url').toString();
                    String lid = sh.getString('lid').toString();

                    final urls = Uri.parse('$url/user_sendcomplaint/');
                    try {
                      final response = await http.post(urls, body: {
                        'complaint': complaint,
                        'lid': lid,
                      });
                      if (response.statusCode == 200) {
                        String status = jsonDecode(response.body)['status'];
                        if (status == 'ok') {
                          Fluttertoast.showToast(msg: 'Success');
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => view_complaint(
                                        title: 'Login',
                                      )));
                        } else {
                          Fluttertoast.showToast(msg: 'Incorrect Password');
                        }
                      } else {
                        Fluttertoast.showToast(msg: 'Network Error');
                      }
                    } catch (e) {
                      Fluttertoast.showToast(msg: e.toString());
                    }
                  }
                },
                child: Text("send"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
