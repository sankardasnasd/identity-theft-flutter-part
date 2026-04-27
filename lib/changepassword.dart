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
      debugShowCheckedModeBanner: false,
      title: 'Cyber Security',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Mychangepasswordpage(title: 'Change Password'),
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
            context, MaterialPageRoute(builder: (context) => HomeNewPage(title: '')));
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: const Color(0xFF125262),
          foregroundColor: Colors.white,
          title: const Text('Security Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 20),
              const Text(
                "Update Password",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
              const Text("Ensure your account stays secure by using a strong password."),
              const SizedBox(height: 40),

              _buildPasswordField(oldpasswordcontroller, 'Old Password', Icons.lock_outline),
              const SizedBox(height: 20),
              _buildPasswordField(newpasswordcontroller, 'New Password', Icons.vpn_key_outlined),
              const SizedBox(height: 20),
              _buildPasswordField(confirmpasswordcontroller, 'Confirm Password', Icons.check_circle_outline),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => _send_data(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF125262),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 5,
                  ),
                  child: const Text('SUBMIT CHANGES', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(TextEditingController controller, String hint, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
      ),
      child: TextField(
        controller: controller,
        obscureText: true,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.indigo),
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  // LOGIC SECTION (Keep exactly as provided)
  void _send_data() async {
    String current = oldpasswordcontroller.text;
    String newp = newpasswordcontroller.text;
    String confirm = confirmpasswordcontroller.text;

    if (current.length == 0) {
      _showSnack('Missing current password');
    }
    // }
    // else if (current.length < 8) {
    //   _showSnack('Current password must be 8 characters');
    // }
    else if (newp.length == 0) {
      _showSnack('Missing new password');
    } else if (newp.length < 8) {
      _showSnack('New password must be 8 characters');
    } else if (confirm.length == 0) {
      _showSnack('Missing confirm password');
    } else if (confirm.length < 8) {
      _showSnack('Confirm password must be 8 characters');
    } else if (newp != confirm) {
      _showSnack('Mismatch between new and confirm password');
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
            Fluttertoast.showToast(msg: 'successfully changed');
            Navigator.push(context, MaterialPageRoute(builder: (context) => login_new_full()));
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

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: Colors.redAccent,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(10),
    ));
  }
}