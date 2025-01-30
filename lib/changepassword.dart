import 'dart:convert';

import 'package:cybercrime/home.dart';
import 'package:cybercrime/login.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'Loginmain.dart';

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
      home: const Mychangepasswordpage(title: 'Flutter Demo Home Page'),
    );
  }
}

class Mychangepasswordpage extends StatefulWidget {
  const Mychangepasswordpage({super.key, required this.title});

  final String title;

  @override
  State<Mychangepasswordpage> createState() => _MychangepasswordpageState();
}

class _MychangepasswordpageState extends State<Mychangepasswordpage> {
  TextEditingController oldpasswordcontroller = TextEditingController();
  TextEditingController newpasswordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();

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
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text('Change password'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: oldpasswordcontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), hintText: 'oldpassword'),
              ),
              SizedBox(
                height: 20,
              ),
              TextField(
                controller: newpasswordcontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), hintText: 'newpassword'),
              ),
              SizedBox(
                height: 20,
              ),
              TextField(
                controller: confirmpasswordcontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(), hintText: 'confirmpassword'),
              ),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                  onPressed: () {
                    _send_data();
                  },
                  child: Text('submit'))
            ],
          ),
        ),
      ),
    );
  }

  void _send_data() async {
    String current = oldpasswordcontroller.text;
    String newp = newpasswordcontroller.text;
    String confirm = confirmpasswordcontroller.text;

    if (current.length == 0) {
      SnackBar snackdemo = SnackBar(
        content: Text('Missing current password'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else if (current.length < 8) {
      SnackBar snackdemo = SnackBar(
        content: Text('Current password must be 8 characters'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else if (newp.length == 0) {
      SnackBar snackdemo = SnackBar(
        content: Text('Missing new password'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else if (newp.length < 8) {
      SnackBar snackdemo = SnackBar(
        content: Text('Current password must be 8 characters'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else if (confirm.length == 0) {
      SnackBar snackdemo = SnackBar(
        content: Text('Missing confirm password'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else if (confirm.length < 8) {
      SnackBar snackdemo = SnackBar(
        content: Text('Current password must be 8 characters'),
        backgroundColor: Colors.green,
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(5),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackdemo);
    } else if (newp != confirm) {
      SnackBar snackdemo = SnackBar(
        content: Text('Mismatch between  new and confirm password'),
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

      final urls = Uri.parse('$url/user_chnagepassword/');
      try {
        final response = await http.post(urls, body: {
          'oldpassword': current,
          'newpassword': newp,
          'confirmpassword': confirm,
          'lid': lid,
        });
        if (response.statusCode == 200) {
          String status = jsonDecode(response.body)['status'];
          if (status == 'ok') {
            // String lid = jsonDecode(response.body)['lid'];
            // sh.setString("lid", lid);
            Fluttertoast.showToast(msg: 'successfully changed');

            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => login_new_full(),
                ));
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
