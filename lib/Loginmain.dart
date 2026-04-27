// import 'dart:convert';
//
// import 'package:animate_do/animate_do.dart';
// import 'package:cybercrime/register.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import '../main.dart';
// import 'home.dart';
// import 'ipmain.dart';
//
// void main() {
//   runApp(const MainApp());
// }
//
// class MainApp extends StatelessWidget {
//   const MainApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData.from(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromRGBO(32, 63, 129, 1.0),
//         ),
//       ),
//       home: login_new_full(),
//     );
//   }
// }
//
// class login_new_full extends StatefulWidget {
//   login_new_full({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   State<login_new_full> createState() => _LoginState();
// }
//
// class _LoginState extends State<login_new_full> {
//   final FocusNode _focusNodePassword = FocusNode();
//   final TextEditingController _controllerUsername = TextEditingController();
//   final TextEditingController _controllerPassword = TextEditingController();
//   final _formkey = GlobalKey<FormState>();
//
//   bool _obscurePassword = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.push(
//             context, MaterialPageRoute(builder: (context) => ipmainp()));
//
//         return false;
//       },
//       child: Scaffold(
//         body: SingleChildScrollView(
//           child: Container(
//             width: double.infinity,
//             height: MediaQuery.of(context).size.height,
//             decoration: BoxDecoration(
//                 gradient: LinearGradient(begin: Alignment.topCenter, colors: [
//               Colors.red.shade900,
//               Colors.white,
//               Colors.black
//             ])),
//             child: Form(
//               key: _formkey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   SizedBox(
//                     height: 80,
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(20),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: <Widget>[
//                         FadeInUp(
//                             duration: Duration(milliseconds: 1000),
//                             child: Text(
//                               "Identity Theft",
//                               style:
//                                   TextStyle(color: Colors.white, fontSize: 40),
//                             )),
//                         SizedBox(
//                           height: 10,
//                         ),
//                         FadeInUp(
//                             duration: Duration(milliseconds: 1300),
//                             child: Text(
//                               "Welcome Back",
//                               style:
//                                   TextStyle(color: Colors.white, fontSize: 18),
//                             )),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   Expanded(
//                     child: Container(
//                       decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.only(
//                               topLeft: Radius.circular(60),
//                               topRight: Radius.circular(60))),
//                       child: Padding(
//                         padding: EdgeInsets.all(30),
//                         child: Column(
//                           children: <Widget>[
//                             SizedBox(
//                               height: 60,
//                             ),
//                             FadeInUp(
//                                 duration: Duration(milliseconds: 1400),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(10),
//                                       boxShadow: [
//                                         BoxShadow(
//                                             color:
//                                                 Color.fromRGBO(225, 95, 27, .3),
//                                             blurRadius: 20,
//                                             offset: Offset(0, 10))
//                                       ]),
//                                   child: Column(
//                                     children: <Widget>[
//                                       Container(
//                                         padding: EdgeInsets.all(10),
//                                         decoration: BoxDecoration(
//                                             border: Border(
//                                                 bottom: BorderSide(
//                                                     color:
//                                                         Colors.grey.shade200))),
//                                         child: TextFormField(
//                                           controller: _controllerUsername,
//                                           decoration: InputDecoration(
//                                               hintText: "Email or Phone number",
//                                               hintStyle:
//                                                   TextStyle(color: Colors.grey),
//                                               border: InputBorder.none),
//                                           onEditingComplete: () =>
//                                               _focusNodePassword.requestFocus(),
//                                           validator: (String? value) {
//                                             if (value == null ||
//                                                 value.isEmpty) {
//                                               return "Email or Phone number.";
//                                             }
//
//                                             return null;
//                                           },
//                                         ),
//                                       ),
//                                       Container(
//                                         padding: EdgeInsets.all(10),
//                                         decoration: BoxDecoration(
//                                             border: Border(
//                                                 bottom: BorderSide(
//                                                     color:
//                                                         Colors.grey.shade200))),
//                                         child: TextFormField(
//                                           controller: _controllerPassword,
//                                           focusNode: _focusNodePassword,
//                                           obscureText: _obscurePassword,
//                                           // obscureText: true,
//                                           decoration: InputDecoration(
//                                               hintText: "Password",
//                                               hintStyle:
//                                                   TextStyle(color: Colors.grey),
//                                               border: InputBorder.none),
//                                           validator: (String? value) {
//                                             if (value == null ||
//                                                 value.isEmpty) {
//                                               return "Please enter password.";
//                                             }
//
//                                             return null;
//                                           },
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 )),
//                             SizedBox(
//                               height: 40,
//                             ),
//                             FadeInUp(
//                                 duration: Duration(milliseconds: 1600),
//                                 child: MaterialButton(
//                                   onPressed: () {
//                                     if (_formkey.currentState!.validate()) {
//                                       senddata();
//                                     }
//                                   },
//                                   height: 50,
//                                   // margin: EdgeInsets.symmetric(horizontal: 50),
//                                   color: Colors.orange[900],
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(50),
//                                   ),
//                                   // decoration: BoxDecoration(
//                                   // ),
//                                   child: Center(
//                                     child: Text(
//                                       "Login",
//                                       style: TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                 )),
//                             SizedBox(
//                               height: 40,
//                             ),
//                             // FadeInUp(
//                             //     duration: Duration(milliseconds: 1500),
//                             //     child: Text(
//                             //       "Don't have an account?",
//                             //       style: TextStyle(color: Colors.grey),
//                             //     )),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 const Text(
//                                   "Don't have an account?",
//                                   style: TextStyle(color: Colors.grey),
//                                 ),
//                                 TextButton(
//                                     onPressed: () {
//                                       Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                               builder: (context) =>
//                                                   MyRegisterPage(
//                                                     title: '',
//                                                   )));
//                                     },
//                                     child: Text(' Register here')),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _focusNodePassword.dispose();
//     _controllerUsername.dispose();
//     _controllerPassword.dispose();
//     super.dispose();
//   }
//
//   void senddata() async {
//     String username = _controllerUsername.text;
//     String password = _controllerPassword.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//
//     final urls = Uri.parse('$url/user_login/');
//     try {
//       final response = await http.post(urls, body: {
//         'username': username,
//         'password': password,
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           String lid = jsonDecode(response.body)['lid'].toString();
//           sh.setString("lid", lid);
//
//           Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => HomeNewPage(title: ''),
//               ));
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   String? validateUsername(String value) {
//     if (value.isEmpty) {
//       return 'Please enter a User Name';
//     }
//     return null;
//   }
//
//   String? validatePassword(String value) {
//     if (value.isEmpty) {
//       return 'Please enter a Password';
//     }
//     return null;
//   }
// }





import 'dart:ui';
import 'dart:convert';

import 'package:animate_do/animate_do.dart';
import 'package:cybercrime/register.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../main.dart';
import 'home.dart';
import 'ipmain.dart';

void main() {
  runApp(const MainApp());
}



class login_new_full extends StatefulWidget {
  login_new_full({Key? key}) : super(key: key);

  @override
  State<login_new_full> createState() => _LoginState();
}

class _LoginState extends State<login_new_full> {
  final FocusNode _focusNodePassword = FocusNode();
  final TextEditingController _controllerUsername = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => ipmainp()));
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF050505),
        body: Stack(
          children: [
            // 🔥 BACKGROUND GLOW
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0.7, 0.9),
                    radius: 0.8,
                    colors: [
                      Color(0xFFFFD36B),
                      Color(0xFFFF7A2F),
                      Color(0xFFB41700),
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.3, 0.6, 1.0],
                  ),
                ),
              ),
            ),

            Positioned(
              right: -60,
              bottom: 120,
              child: _glowCircle(const Color(0xFFFF3C00)),
            ),

            Positioned(
              left: 10,
              bottom: 30,
              child: _glowCircle(const Color(0xFF8D5CFF), size: 180),
            ),

            // 🔥 GLASS EFFECT
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(
                  color: Colors.black.withOpacity(0.25),
                ),
              ),
            ),

            // 🔥 CONTENT
            SafeArea(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                child: Form(
                  key: _formkey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),

                      FadeInUp(
                        duration: const Duration(milliseconds: 1000),
                        child: const Text(
                          "IDNEXUS",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      FadeInUp(
                        duration: const Duration(milliseconds: 1200),
                        child: const Text(
                          "Welcome Back",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ),

                      const Spacer(),

                      // 🔥 INPUT BOX (GLASS)
                      FadeInUp(
                        duration: const Duration(milliseconds: 1400),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.1)),
                          ),
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _controllerUsername,
                                style: const TextStyle(color: Colors.white),
                                decoration: const InputDecoration(
                                  hintText: "Email or Phone number",
                                  hintStyle:
                                  TextStyle(color: Colors.white54),
                                  border: InputBorder.none,
                                ),
                                onEditingComplete: () =>
                                    _focusNodePassword.requestFocus(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Email or Phone number.";
                                  }
                                  return null;
                                },
                              ),
                              Divider(color: Colors.white.withOpacity(0.1)),
                              TextFormField(
                                controller: _controllerPassword,
                                focusNode: _focusNodePassword,
                                obscureText: _obscurePassword,
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: "Password",
                                  hintStyle: const TextStyle(
                                      color: Colors.white54),
                                  border: InputBorder.none,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: Colors.white54,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword =
                                        !_obscurePassword;
                                      });
                                    },
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please enter password.";
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🔥 LOGIN BUTTON
                      FadeInUp(
                        duration: const Duration(milliseconds: 1600),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(50),
                          onTap: () {
                            if (_formkey.currentState!.validate()) {
                              senddata();
                            }
                          },
                          child: Container(
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFF4D00),
                                  Color(0xFFFF8A00)
                                ],
                              ),
                              borderRadius: BorderRadius.circular(50),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                  const Color(0xFFFF4D00).withOpacity(0.4),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 🔥 REGISTER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.white70),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          MyRegisterPage(title: '')));
                            },
                            child: const Text(
                              "Register",
                              style: TextStyle(color: Colors.orange),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔥 GLOW
  Widget _glowCircle(Color color, {double size = 250}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 140,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _focusNodePassword.dispose();
    _controllerUsername.dispose();
    _controllerPassword.dispose();
    super.dispose();
  }

  void senddata() async {
    String username = _controllerUsername.text;
    String password = _controllerPassword.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/user_login/');
    try {
      final response = await http.post(urls, body: {
        'username': username,
        'password': password,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String lid = jsonDecode(response.body)['lid'].toString();
          sh.setString("lid", lid);

          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomeNewPage(title: ''),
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