// import 'dart:convert';
//
// import 'package:animate_do/animate_do.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'Loginmain.dart';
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
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.from(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromRGBO(32, 63, 129, 1.0),
//         ),
//       ),
//       home: const ipmainp(),
//     );
//   }
// }
//
// class ipmainp extends StatefulWidget {
//   const ipmainp({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   State<ipmainp> createState() => _LoginState();
// }
//
// class _LoginState extends State<ipmainp> {
//   final FocusNode _focusNodePassword = FocusNode();
//   final TextEditingController _controllerUsername = TextEditingController();
//   final _formkey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     super.initState();
//     // Load the saved IP when the page initializes
//     _loadSavedIp();
//   }
//
//   // Function to retrieve the IP from SharedPreferences
//   void _loadSavedIp() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     // We extract the IP from the stored URL or you can store just the IP string
//     String? savedIp = sh.getString('saved_ip_only');
//     if (savedIp != null) {
//       setState(() {
//         _controllerUsername.text = savedIp;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return false;
//       },
//       child: Scaffold(
//         body: SingleChildScrollView(
//           child: Container(
//             width: double.infinity,
//             height: MediaQuery.of(context).size.height,
//             decoration: BoxDecoration(
//                 gradient: LinearGradient(begin: Alignment.topCenter, colors: [
//                   Colors.green.shade900,
//                   Colors.blue.shade800,
//                   Colors.white
//                 ])),
//             child: Form(
//               key: _formkey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   const SizedBox(height: 80),
//                   Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: <Widget>[
//                         FadeInUp(
//                             duration: const Duration(milliseconds: 1000),
//                             child: const Text(
//                               "Ip Page",
//                               style:
//                               TextStyle(color: Colors.white, fontSize: 40),
//                             )),
//                         const SizedBox(height: 10),
//                         FadeInUp(
//                             duration: const Duration(milliseconds: 1300),
//                             child: const Text(
//                               "Welcome Back",
//                               style:
//                               TextStyle(color: Colors.white, fontSize: 18),
//                             )),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Expanded(
//                     child: Container(
//                       decoration: const BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.only(
//                               topLeft: Radius.circular(60),
//                               topRight: Radius.circular(60))),
//                       child: Padding(
//                         padding: const EdgeInsets.all(30),
//                         child: Column(
//                           children: <Widget>[
//                             const SizedBox(height: 60),
//                             FadeInUp(
//                                 duration: const Duration(milliseconds: 1400),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(10),
//                                       boxShadow: const [
//                                         BoxShadow(
//                                             color:
//                                             Color.fromRGBO(225, 95, 27, .3),
//                                             blurRadius: 20,
//                                             offset: Offset(0, 10))
//                                       ]),
//                                   child: Column(
//                                     children: <Widget>[
//                                       Container(
//                                         padding: const EdgeInsets.all(10),
//                                         decoration: BoxDecoration(
//                                             border: Border(
//                                                 bottom: BorderSide(
//                                                     color:
//                                                     Colors.grey.shade200))),
//                                         child: TextFormField(
//                                           controller: _controllerUsername,
//                                           keyboardType: TextInputType.number,
//                                           decoration: const InputDecoration(
//                                               hintText: "Enter Ip Address",
//                                               hintStyle:
//                                               TextStyle(color: Colors.grey),
//                                               border: InputBorder.none),
//                                           validator: (String? value) {
//                                             if (value == null ||
//                                                 value.isEmpty) {
//                                               return "Enter Valid Ip Address.";
//                                             }
//                                             return null;
//                                           },
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 )),
//                             const SizedBox(height: 40),
//                             FadeInUp(
//                                 duration: const Duration(milliseconds: 1600),
//                                 child: MaterialButton(
//                                   onPressed: () {
//                                     if (_formkey.currentState!.validate()) {
//                                       senddata();
//                                     }
//                                   },
//                                   height: 50,
//                                   color: Colors.orange[900],
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(50),
//                                   ),
//                                   child: const Center(
//                                     child: Text(
//                                       "Connect",
//                                       style: TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                 )),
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
//     super.dispose();
//   }
//
//   void senddata() async {
//     String ip = _controllerUsername.text.trim();
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//
//     // Save the raw IP address for the auto-fill feature next time
//     sh.setString("saved_ip_only", ip);
//
//     // Construct and save the base URLs
//     sh.setString("url", "http://$ip:8000/myapp");
//     sh.setString("img_url", "http://$ip:8000");
//
//     Fluttertoast.showToast(msg: "IP Saved: $ip");
//
//     Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => login_new_full(),
//         ));
//   }
// }


import 'dart:ui';
import 'dart:convert';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'Loginmain.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ipmainp(),
    );
  }
}

class ipmainp extends StatefulWidget {
  const ipmainp({Key? key}) : super(key: key);

  @override
  State<ipmainp> createState() => _LoginState();
}

class _LoginState extends State<ipmainp> {
  final FocusNode _focusNodePassword = FocusNode();
  final TextEditingController _controllerUsername = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _loadSavedIp();
  }

  void _loadSavedIp() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String? savedIp = sh.getString('saved_ip_only');
    if (savedIp != null) {
      setState(() {
        _controllerUsername.text = savedIp;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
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

            // 🔥 RED GLOW
            Positioned(
              right: -60,
              bottom: 120,
              child: _glowCircle(const Color(0xFFFF3C00)),
            ),

            // 🔥 PURPLE GLOW
            Positioned(
              left: 10,
              bottom: 30,
              child: _glowCircle(const Color(0xFF8D5CFF), size: 180),
            ),

            // 🔥 GLASS BLUR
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
                          "IP Setup",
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
                          "Connect to your server",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ),

                      const Spacer(),

                      // 🔥 INPUT FIELD (GLASS STYLE)
                      FadeInUp(
                        duration: const Duration(milliseconds: 1400),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.1)),
                          ),
                          child: Center(
                            child: TextFormField(
                              controller: _controllerUsername,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(color: Colors.white),
                              decoration: const InputDecoration(
                                hintText: "Enter IP Address",
                                hintStyle: TextStyle(color: Colors.white54),
                                border: InputBorder.none,
                              ),
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return "Enter Valid Ip Address.";
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🔥 CONNECT BUTTON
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
                                "Connect",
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

                      const SizedBox(height: 40),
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

  // 🔥 GLOW WIDGET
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
    super.dispose();
  }

  void senddata() async {
    String ip = _controllerUsername.text.trim();

    SharedPreferences sh = await SharedPreferences.getInstance();

    sh.setString("saved_ip_only", ip);
    sh.setString("url", "http://$ip:8000/myapp");
    sh.setString("img_url", "http://$ip:8000");

    Fluttertoast.showToast(msg: "IP Saved: $ip");

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => login_new_full(),
      ),
    );
  }
}