// import 'dart:convert';
// import 'dart:io';
//
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'Loginmain.dart'; // Ensure this file exists
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Register',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const MyRegisterPage(title: 'User Registration'),
//     );
//   }
// }
//
// class MyRegisterPage extends StatefulWidget {
//   const MyRegisterPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<MyRegisterPage> createState() => _MyRegisterPageState();
// }
//
// class _MyRegisterPageState extends State<MyRegisterPage> {
//   String gender = "Male";
//   final formkey = GlobalKey<FormState>();
//
//   // Controllers
//   TextEditingController namecontroller = TextEditingController();
//   TextEditingController emailcontroller = TextEditingController();
//   TextEditingController phonecontroller = TextEditingController();
//   TextEditingController pincontroller = TextEditingController();
//   TextEditingController postcotroller = TextEditingController();
//   TextEditingController placecontroller = TextEditingController();
//   TextEditingController dobcontroller = TextEditingController();
//   TextEditingController aadhaarcontroller = TextEditingController(); // New Field
//   TextEditingController passwordcontroller = TextEditingController();
//   TextEditingController confirmpasswordcontroller = TextEditingController();
//   TextEditingController prefered_languagecontroller = TextEditingController();
//
//   String photo = '';
//   File? _selectedImage;
//   String? _encodedImage;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Register'),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: formkey,
//           child: Card(
//             elevation: 6,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   _inputField(
//                     controller: namecontroller,
//                     hint: "Full Name",
//                     icon: Icons.person,
//                     validator: (v) => v!.isEmpty ? "Enter name" : null,
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: emailcontroller,
//                     hint: "Email",
//                     icon: Icons.email,
//                     validator: (value) {
//                       if (value!.isEmpty ||
//                           !RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+")
//                               .hasMatch(value)) {
//                         return "Enter valid email";
//                       }
//                       return null;
//                     },
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: phonecontroller,
//                     hint: "Phone Number",
//                     icon: Icons.phone,
//                     keyboard: TextInputType.phone,
//                     validator: (value) {
//                       if (value!.isEmpty ||
//                           !RegExp(r"^[6789][0-9]{9}$").hasMatch(value)) {
//                         return "Enter valid phone";
//                       }
//                       return null;
//                     },
//                   ),
//                   _gap(),
//                   // Aadhaar Field Added Here
//                   _inputField(
//                     controller: aadhaarcontroller,
//                     hint: "Aadhaar Number (12 digits)",
//                     icon: Icons.credit_card,
//                     keyboard: TextInputType.number,
//                     validator: (value) {
//                       if (value!.isEmpty ||
//                           !RegExp(r"^[2-9]{1}[0-9]{11}$").hasMatch(value)) {
//                         return "Enter valid 12-digit Aadhaar";
//                       }
//                       return null;
//                     },
//                   ),
//                   _gap(),
//                   GestureDetector(
//                     onTap: _checkPermissionAndChooseImage,
//                     child: Container(
//                       height: 180,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(16),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                       child: _selectedImage != null
//                           ? ClipRRect(
//                         borderRadius: BorderRadius.circular(16),
//                         child: Image.file(
//                           _selectedImage!,
//                           fit: BoxFit.cover,
//                         ),
//                       )
//                           : Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: const [
//                           Icon(Icons.image, size: 50),
//                           SizedBox(height: 8),
//                           Text("Select Profile Image"),
//                         ],
//                       ),
//                     ),
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: pincontroller,
//                     hint: "PIN Code",
//                     icon: Icons.pin,
//                     keyboard: TextInputType.number,
//                     validator: (value) {
//                       if (value!.isEmpty ||
//                           !RegExp(r"^[6][0-9]{5}$").hasMatch(value)) {
//                         return "Enter valid PIN";
//                       }
//                       return null;
//                     },
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: postcotroller,
//                     hint: "Post",
//                     icon: Icons.work,
//                     validator: (v) => v!.isEmpty ? "Enter post" : null,
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: placecontroller,
//                     hint: "Place",
//                     icon: Icons.location_on,
//                     validator: (v) => v!.isEmpty ? "Enter place" : null,
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: prefered_languagecontroller,
//                     hint: "Preferred Language",
//                     icon: Icons.language,
//                     validator: (v) => v!.isEmpty ? "Enter language" : null,
//                   ),
//                   _gap(),
//                   const Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       "Gender",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: ["Male", "Female", "Other"].map((g) {
//                       return ChoiceChip(
//                         label: Text(g),
//                         selected: gender == g,
//                         onSelected: (_) {
//                           setState(() => gender = g);
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: dobcontroller,
//                     hint: "Date of Birth",
//                     icon: Icons.calendar_month,
//                     readOnly: true,
//                     onTap: () async {
//                       DateTime? pickedDate = await showDatePicker(
//                         context: context,
//                         initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
//                         firstDate: DateTime(1900),
//                         lastDate: DateTime.now(),
//                       );
//                       if (pickedDate != null) {
//                         dobcontroller.text = pickedDate.toString().split(' ')[0];
//                       }
//                     },
//                     validator: (v) => v!.isEmpty ? "Select DOB" : null,
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: passwordcontroller,
//                     hint: "Password",
//                     icon: Icons.lock,
//                     obscure: true,
//                     validator: (v) => v!.length < 6 ? "Min 6 characters" : null,
//                   ),
//                   _gap(),
//                   _inputField(
//                     controller: confirmpasswordcontroller,
//                     hint: "Confirm Password",
//                     icon: Icons.lock_outline,
//                     obscure: true,
//                     validator: (v) {
//                       if (v!.isEmpty) return "Confirm password";
//                       if (v != passwordcontroller.text) return "Passwords do not match";
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14)),
//                       ),
//                       onPressed: () {
//                         if (_selectedImage == null) {
//                           Fluttertoast.showToast(msg: "Please Choose an Image");
//                         } else if (formkey.currentState!.validate()) {
//                           _send_data();
//                         }
//                       },
//                       child: const Text(
//                         "REGISTER",
//                         style: TextStyle(fontSize: 18),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _send_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? "";
//
//     if (url.isEmpty) {
//       Fluttertoast.showToast(msg: "Base URL not found");
//       return;
//     }
//
//     final urls = Uri.parse('$url/user_register/');
//     try {
//       final response = await http.post(urls, body: {
//         'firstname': namecontroller.text,
//         'email': emailcontroller.text,
//         'dateofbirth': dobcontroller.text,
//         'country': placecontroller.text,
//         'gender': gender,
//         'phonenumber': phonecontroller.text,
//         'prefered_language': prefered_languagecontroller.text,
//         'image': photo,
//         'pin': pincontroller.text,
//         'post': postcotroller.text,
//         'aadhaar': aadhaarcontroller.text, // Added to POST body
//         'password': passwordcontroller.text,
//         'confirmpassword': confirmpasswordcontroller.text,
//       });
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           Fluttertoast.showToast(msg: 'Registered successfully');
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => login_new_full(),
//               ));
//         } else {
//           Fluttertoast.showToast(msg: data['status'] ?? 'Registration Failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Server Error: ${response.statusCode}");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Connection Error: $e");
//     }
//   }
//
//   Future<void> _chooseAndUploadImage() async {
//     final picker = ImagePicker();
//     final pickedImage = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
//
//     if (pickedImage != null) {
//       setState(() {
//         _selectedImage = File(pickedImage.path);
//         _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
//         photo = _encodedImage.toString();
//       });
//     }
//   }
//
//   Future<void> _checkPermissionAndChooseImage() async {
//     final status = await Permission.photos.request();
//       _chooseAndUploadImage();
//   }
// }
//
// // Helper Widgets
// Widget _gap() => const SizedBox(height: 16);
//
// Widget _inputField({
//   required TextEditingController controller,
//   required String hint,
//   required IconData icon,
//   bool obscure = false,
//   bool readOnly = false,
//   TextInputType keyboard = TextInputType.text,
//   String? Function(String?)? validator,
//   VoidCallback? onTap,
// }) {
//   return TextFormField(
//     controller: controller,
//     obscureText: obscure,
//     readOnly: readOnly,
//     keyboardType: keyboard,
//     validator: validator,
//     onTap: onTap,
//     decoration: InputDecoration(
//       prefixIcon: Icon(icon),
//       hintText: hint,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//       ),
//     ),
//   );
// }







//
// import 'dart:ui';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'Loginmain.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MyRegisterPage(title: ''),
//     );
//   }
// }
//
// class MyRegisterPage extends StatefulWidget {
//   const MyRegisterPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<MyRegisterPage> createState() => _MyRegisterPageState();
// }
//
// class _MyRegisterPageState extends State<MyRegisterPage> {
//   String gender = "Male";
//   final formkey = GlobalKey<FormState>();
//
//   TextEditingController namecontroller = TextEditingController();
//   TextEditingController emailcontroller = TextEditingController();
//   TextEditingController phonecontroller = TextEditingController();
//   TextEditingController pincontroller = TextEditingController();
//   // TextEditingController postcotroller = TextEditingController();
//   TextEditingController placecontroller = TextEditingController();
//   TextEditingController dobcontroller = TextEditingController();
//   // TextEditingController aadhaarcontroller = TextEditingController();
//   TextEditingController passwordcontroller = TextEditingController();
//   TextEditingController confirmpasswordcontroller = TextEditingController();
//   // TextEditingController prefered_languagecontroller = TextEditingController();
//
//   String photo = '';
//   File? _selectedImage;
//   String? _encodedImage;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF050505),
//       body: Stack(
//         children: [
//           // 🔥 BACKGROUND GLOW
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: RadialGradient(
//                   center: Alignment(0.7, 0.9),
//                   radius: 0.8,
//                   colors: [
//                     Color(0xFFFFD36B),
//                     Color(0xFFFF7A2F),
//                     Color(0xFFB41700),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           Positioned(
//             right: -60,
//             bottom: 120,
//             child: _glowCircle(const Color(0xFFFF3C00)),
//           ),
//
//           Positioned(
//             left: 10,
//             bottom: 30,
//             child: _glowCircle(const Color(0xFF8D5CFF), size: 180),
//           ),
//
//           // 🔥 GLASS LAYER
//           Positioned.fill(
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
//               child: Container(color: Colors.black.withOpacity(0.25)),
//             ),
//           ),
//
//           // 🔥 CONTENT
//           SafeArea(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Form(
//                 key: formkey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 10),
//
//                     const Text(
//                       "Create Account",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 30,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     _glassInput(namecontroller, "Full Name", Icons.person),
//                     _gap(),
//                     _glassInput(emailcontroller, "Email", Icons.email),
//                     _gap(),
//                     _glassInput(phonecontroller, "Phone", Icons.phone),
//                     _gap(),
//                     // _glassInput(
//                     //     aadhaarcontroller, "Aadhaar Number", Icons.credit_card),
//
//                     _gap(),
//
//                     // 🔥 IMAGE PICKER
//                     GestureDetector(
//                       onTap: _checkPermissionAndChooseImage,
//                       child: Container(
//                         height: 160,
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.08),
//                           borderRadius: BorderRadius.circular(20),
//                           border:
//                           Border.all(color: Colors.white.withOpacity(0.1)),
//                         ),
//                         child: _selectedImage != null
//                             ? ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: Image.file(_selectedImage!,
//                               fit: BoxFit.cover),
//                         )
//                             : const Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.image,
//                                   size: 40, color: Colors.white70),
//                               SizedBox(height: 8),
//                               Text("Select Profile Image",
//                                   style:
//                                   TextStyle(color: Colors.white70)),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     // _gap(),
//                     // _glassInput(pincontroller, "PIN Code", Icons.pin),
//                     _gap(),
//                     // _glassInput(postcotroller, "Post", Icons.work),
//                     _gap(),
//                     _glassInput(placecontroller, "Place", Icons.location_on),
//                     _gap(),
//                     // _glassInput(prefered_languagecontroller,
//                     //     "Preferred Language", Icons.language),
//
//                     _gap(),
//
//                     const Text("Gender",
//                         style: TextStyle(color: Colors.white70)),
//
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: ["Male", "Female", "Other"].map((g) {
//                         return ChoiceChip(
//                           label: Text(g),
//                           selected: gender == g,
//                           selectedColor: Colors.orange,
//                           backgroundColor: Colors.white12,
//                           labelStyle:
//                           const TextStyle(color: Colors.white),
//                           onSelected: (_) {
//                             setState(() => gender = g);
//                           },
//                         );
//                       }).toList(),
//                     ),
//
//                     _gap(),
//                     _glassInput(
//                         dobcontroller, "Date of Birth", Icons.calendar_month,
//                         readOnly: true, onTap: () async {
//                       DateTime? pickedDate = await showDatePicker(
//                         context: context,
//                         initialDate:
//                         DateTime.now().subtract(const Duration(days: 365 * 18)),
//                         firstDate: DateTime(1900),
//                         lastDate: DateTime.now(),
//                       );
//                       if (pickedDate != null) {
//                         dobcontroller.text =
//                         pickedDate.toString().split(' ')[0];
//                       }
//                     }),
//
//                     _gap(),
//                     _glassInput(passwordcontroller, "Password", Icons.lock,
//                         obscure: true),
//                     _gap(),
//                     _glassInput(confirmpasswordcontroller,
//                         "Confirm Password", Icons.lock_outline,
//                         obscure: true),
//
//                     const SizedBox(height: 30),
//
//                     // 🔥 BUTTON
//                     InkWell(
//                       onTap: () {
//                         if (_selectedImage == null) {
//                           Fluttertoast.showToast(
//                               msg: "Please Choose an Image");
//                         } else if (formkey.currentState!.validate()) {
//                           _send_data();
//                         }
//                       },
//                       child: Container(
//                         height: 60,
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [Color(0xFFFF4D00), Color(0xFFFF8A00)],
//                           ),
//                           borderRadius: BorderRadius.circular(50),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             "REGISTER",
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // 🔥 GLASS INPUT
//   Widget _glassInput(TextEditingController controller, String hint,
//       IconData icon,
//       {bool obscure = false,
//         bool readOnly = false,
//         VoidCallback? onTap}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.white.withOpacity(0.1)),
//       ),
//       child: TextFormField(
//         controller: controller,
//         obscureText: obscure,
//         readOnly: readOnly,
//         onTap: onTap,
//         style: const TextStyle(color: Colors.white),
//         decoration: InputDecoration(
//           icon: Icon(icon, color: Colors.white70),
//           hintText: hint,
//           hintStyle: const TextStyle(color: Colors.white54),
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
//
//   Widget _glowCircle(Color color, {double size = 250}) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: color.withOpacity(0.2),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.3),
//             blurRadius: 140,
//             spreadRadius: 30,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _gap() => const SizedBox(height: 16);
//
//   // 🔥 ALL YOUR ORIGINAL FUNCTIONS (UNCHANGED)
//   void _send_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? "";
//
//     if (url.isEmpty) {
//       Fluttertoast.showToast(msg: "Base URL not found");
//       return;
//     }
//
//     final urls = Uri.parse('$url/user_register/');
//     try {
//       final response = await http.post(urls, body: {
//         'firstname': namecontroller.text,
//         'email': emailcontroller.text,
//         'dateofbirth': dobcontroller.text,
//         'country': placecontroller.text,
//         'gender': gender,
//         'phonenumber': phonecontroller.text,
//         // 'prefered_language': prefered_languagecontroller.text,
//         'image': photo,
//         // 'pin': pincontroller.text,
//         // 'post': postcotroller.text,
//         // 'aadhaar': aadhaarcontroller.text,
//         'password': passwordcontroller.text,
//         'confirmpassword': confirmpasswordcontroller.text,
//       });
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           Fluttertoast.showToast(msg: 'Registered successfully');
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => login_new_full(),
//               ));
//         } else {
//           Fluttertoast.showToast(msg: data['status'] ?? 'Registration Failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Server Error: ${response.statusCode}");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Connection Error: $e");
//     }
//   }
//
//   Future<void> _chooseAndUploadImage() async {
//     final picker = ImagePicker();
//     final pickedImage =
//     await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
//
//     if (pickedImage != null) {
//       setState(() {
//         _selectedImage = File(pickedImage.path);
//         _encodedImage =
//             base64Encode(_selectedImage!.readAsBytesSync());
//         photo = _encodedImage.toString();
//       });
//     }
//   }
//
//   Future<void> _checkPermissionAndChooseImage() async {
//     await Permission.photos.request();
//     _chooseAndUploadImage();
//   }
// }




// import 'dart:ui';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'Loginmain.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MyRegisterPage(title: ''),
//     );
//   }
// }
//
// class MyRegisterPage extends StatefulWidget {
//   const MyRegisterPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<MyRegisterPage> createState() => _MyRegisterPageState();
// }
//
// class _MyRegisterPageState extends State<MyRegisterPage> {
//   String gender = "Male";
//   final formkey = GlobalKey<FormState>();
//
//   TextEditingController namecontroller = TextEditingController();
//   TextEditingController emailcontroller = TextEditingController();
//   TextEditingController phonecontroller = TextEditingController();
//   TextEditingController placecontroller = TextEditingController();
//   TextEditingController dobcontroller = TextEditingController();
//   TextEditingController passwordcontroller = TextEditingController();
//   TextEditingController confirmpasswordcontroller = TextEditingController();
//   TextEditingController pincontroller = TextEditingController();
//
//   String photo = '';
//   File? _selectedImage;
//   String? _encodedImage;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF050505),
//       body: Stack(
//         children: [
//           // 🔥 BACKGROUND GLOW
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: RadialGradient(
//                   center: Alignment(0.7, 0.9),
//                   radius: 0.8,
//                   colors: [
//                     Color(0xFFFFD36B),
//                     Color(0xFFFF7A2F),
//                     Color(0xFFB41700),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           Positioned(
//             right: -60,
//             bottom: 120,
//             child: _glowCircle(const Color(0xFFFF3C00)),
//           ),
//
//           Positioned(
//             left: 10,
//             bottom: 30,
//             child: _glowCircle(const Color(0xFF8D5CFF), size: 180),
//           ),
//
//           // 🔥 GLASS LAYER
//           Positioned.fill(
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
//               child: Container(color: Colors.black.withOpacity(0.25)),
//             ),
//           ),
//
//           // 🔥 CONTENT
//           SafeArea(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Form(
//                 key: formkey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 10),
//
//                     const Text(
//                       "Create Account",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 30,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     _glassInput(namecontroller, "Full Name", Icons.person),
//                     _gap(),
//                     _glassInput(emailcontroller, "Email", Icons.email),
//                     _gap(),
//                     _glassInput(phonecontroller, "Phone", Icons.phone),
//   _gap(),
//                     _glassInput(pincontroller, "Pin", Icons.pin),
//
//                     _gap(),
//
//                     // 🔥 IMAGE PICKER
//                     GestureDetector(
//                       onTap: _checkPermissionAndChooseImage,
//                       child: Container(
//                         height: 160,
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.08),
//                           borderRadius: BorderRadius.circular(20),
//                           border:
//                           Border.all(color: Colors.white.withOpacity(0.1)),
//                         ),
//                         child: _selectedImage != null
//                             ? ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: Image.file(_selectedImage!,
//                               fit: BoxFit.cover),
//                         )
//                             : const Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.image,
//                                   size: 40, color: Colors.white70),
//                               SizedBox(height: 8),
//                               Text("Select Profile Image",
//                                   style:
//                                   TextStyle(color: Colors.white70)),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     _gap(),
//                     _glassInput(placecontroller, "Place", Icons.location_on),
//
//                     _gap(),
//
//                     const Text("Gender",
//                         style: TextStyle(color: Colors.white70)),
//
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: ["Male", "Female", "Other"].map((g) {
//                         return ChoiceChip(
//                           label: Text(g),
//                           selected: gender == g,
//                           selectedColor: Colors.orange,
//                           backgroundColor: Colors.white12,
//                           labelStyle:
//                           const TextStyle(color: Colors.black),
//                           onSelected: (_) {
//                             setState(() => gender = g);
//                           },
//                         );
//                       }).toList(),
//                     ),
//
//                     _gap(),
//                     _glassInput(
//                         dobcontroller, "Date of Birth", Icons.calendar_month,
//                         readOnly: true, onTap: () async {
//                       DateTime? pickedDate = await showDatePicker(
//                         context: context,
//                         initialDate: DateTime.now()
//                             .subtract(const Duration(days: 365 * 18)),
//                         firstDate: DateTime(1900),
//                         lastDate: DateTime.now(),
//                       );
//                       if (pickedDate != null) {
//                         dobcontroller.text =
//                         pickedDate.toString().split(' ')[0];
//                       }
//                     }),
//
//                     _gap(),
//                     _glassInput(passwordcontroller, "Password", Icons.lock,
//                         obscure: true),
//                     _gap(),
//                     _glassInput(confirmpasswordcontroller,
//                         "Confirm Password", Icons.lock_outline,
//                         obscure: true),
//
//                     const SizedBox(height: 30),
//
//                     // 🔥 BUTTON
//                     InkWell(
//                       onTap: () {
//                         if (_selectedImage == null) {
//                           Fluttertoast.showToast(
//                               msg: "Please Choose an Image");
//                         } else if (formkey.currentState!.validate()) {
//                           _send_data();
//                         }
//                       },
//                       child: Container(
//                         height: 60,
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [Color(0xFFFF4D00), Color(0xFFFF8A00)],
//                           ),
//                           borderRadius: BorderRadius.circular(50),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             "REGISTER",
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // 🔥 GLASS INPUT
//   Widget _glassInput(TextEditingController controller, String hint,
//       IconData icon,
//       {bool obscure = false,
//         bool readOnly = false,
//         VoidCallback? onTap}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.white.withOpacity(0.1)),
//       ),
//       child: TextFormField(
//         controller: controller,
//         obscureText: obscure,
//         readOnly: readOnly,
//         onTap: onTap,
//         style: const TextStyle(color: Colors.white),
//         decoration: InputDecoration(
//           icon: Icon(icon, color: Colors.white70),
//           hintText: hint,
//           hintStyle: const TextStyle(color: Colors.white54),
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
//
//   Widget _glowCircle(Color color, {double size = 250}) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: color.withOpacity(0.2),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.3),
//             blurRadius: 140,
//             spreadRadius: 30,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _gap() => const SizedBox(height: 16);
//
//   // 🔥 ORIGINAL LOGIC (UNCHANGED)
//   void _send_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? "";
//
//     if (url.isEmpty) {
//       Fluttertoast.showToast(msg: "Base URL not found");
//       return;
//     }
//
//     final urls = Uri.parse('$url/user_register/');
//     try {
//       final response = await http.post(urls, body: {
//         'firstname': namecontroller.text,
//         'email': emailcontroller.text,
//         'dateofbirth': dobcontroller.text,
//         'country': placecontroller.text,
//         'gender': gender,
//         'pin': pincontroller,
//         'phonenumber': phonecontroller.text,
//         'image': photo,
//         'password': passwordcontroller.text,
//         'confirmpassword': confirmpasswordcontroller.text,
//       });
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           Fluttertoast.showToast(msg: 'Registered successfully');
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => login_new_full(),
//               ));
//         } else {
//           Fluttertoast.showToast(msg: data['status'] ?? 'Registration Failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Server Error: ${response.statusCode}");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Connection Error: $e");
//     }
//   }
//
//   Future<void> _chooseAndUploadImage() async {
//     final picker = ImagePicker();
//     final pickedImage =
//     await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
//
//     if (pickedImage != null) {
//       setState(() {
//         _selectedImage = File(pickedImage.path);
//         _encodedImage =
//             base64Encode(_selectedImage!.readAsBytesSync());
//         photo = _encodedImage.toString();
//       });
//     }
//   }
//
//   Future<void> _checkPermissionAndChooseImage() async {
//     await Permission.photos.request();
//     _chooseAndUploadImage();
//   }
// }


import 'dart:ui';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Loginmain.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyRegisterPage(title: ''),
    );
  }
}

class MyRegisterPage extends StatefulWidget {
  const MyRegisterPage({super.key, required this.title});
  final String title;

  @override
  State<MyRegisterPage> createState() => _MyRegisterPageState();
}

class _MyRegisterPageState extends State<MyRegisterPage> {
  String gender = "Male";
  final formkey = GlobalKey<FormState>();

  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController placecontroller = TextEditingController();
  TextEditingController dobcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();
  TextEditingController pincontroller = TextEditingController();

  String photo = '';
  File? _selectedImage;
  String? _encodedImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      body: Stack(
        children: [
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

          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(color: Colors.black.withOpacity(0.25)),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    const Text(
                      "Create Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    _glassInput(namecontroller, "Full Name", Icons.person),
                    _gap(),
                    _glassInput(emailcontroller, "Email", Icons.email),
                    _gap(),
                    _glassInput(phonecontroller, "Phone", Icons.phone),
                    _gap(),
                    _glassInput(pincontroller, "Pin", Icons.pin),
                    _gap(),

                    GestureDetector(
                      onTap: _checkPermissionAndChooseImage,
                      child: Container(
                        height: 160,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        child: _selectedImage != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.file(
                            _selectedImage!,
                            fit: BoxFit.cover,
                          ),
                        )
                            : const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.image,
                                size: 40,
                                color: Colors.white70,
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Select Profile Image",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    _gap(),
                    _glassInput(placecontroller, "Place", Icons.location_on),
                    _gap(),

                    const Text(
                      "Gender",
                      style: TextStyle(color: Colors.white70),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: ["Male", "Female", "Other"].map((g) {
                        return ChoiceChip(
                          label: Text(g),
                          selected: gender == g,
                          selectedColor: Colors.orange,
                          backgroundColor: Colors.white12,
                          labelStyle: const TextStyle(color: Colors.black),
                          onSelected: (_) {
                            setState(() => gender = g);
                          },
                        );
                      }).toList(),
                    ),

                    _gap(),

                    _glassInput(
                      dobcontroller,
                      "Date of Birth",
                      Icons.calendar_month,
                      readOnly: true,
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now().subtract(
                            const Duration(days: 365 * 18),
                          ),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );

                        if (pickedDate != null) {
                          dobcontroller.text =
                          pickedDate.toString().split(' ')[0];
                        }
                      },
                    ),

                    _gap(),

                    _glassInput(
                      passwordcontroller,
                      "Password",
                      Icons.lock,
                      obscure: true,
                    ),

                    _gap(),

                    _glassInput(
                      confirmpasswordcontroller,
                      "Confirm Password",
                      Icons.lock_outline,
                      obscure: true,
                    ),

                    const SizedBox(height: 30),

                    InkWell(
                      onTap: () {
                        if (_selectedImage == null) {
                          Fluttertoast.showToast(
                            msg: "Please Choose an Image",
                          );
                        } else if (passwordcontroller.text !=
                            confirmpasswordcontroller.text) {
                          Fluttertoast.showToast(
                            msg: "Password and Confirm Password do not match",
                          );
                        } else if (formkey.currentState!.validate()) {
                          _send_data();
                        }
                      },
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFF4D00),
                              Color(0xFFFF8A00),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Center(
                          child: Text(
                            "REGISTER",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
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
    );
  }

  Widget _glassInput(
      TextEditingController controller,
      String hint,
      IconData icon, {
        bool obscure = false,
        bool readOnly = false,
        VoidCallback? onTap,
      }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        readOnly: readOnly,
        onTap: onTap,
        style: const TextStyle(color: Colors.white),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "$hint is required";
          }
          return null;
        },
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.white70),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          border: InputBorder.none,
          errorStyle: const TextStyle(color: Colors.orangeAccent),
        ),
      ),
    );
  }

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

  Widget _gap() => const SizedBox(height: 16);

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? "";

    if (url.isEmpty) {
      Fluttertoast.showToast(msg: "Base URL not found");
      return;
    }

    final urls = Uri.parse('$url/user_register/');

    try {
      final response = await http.post(urls, body: {
        'firstname': namecontroller.text,
        'email': emailcontroller.text,
        'dateofbirth': dobcontroller.text,
        'country': placecontroller.text,
        'gender': gender,
        'pin': pincontroller.text,
        'phonenumber': phonecontroller.text,
        'image': photo,
        'password': passwordcontroller.text,
        'confirmpassword': confirmpasswordcontroller.text,
      });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['status'] == 'ok') {
          Fluttertoast.showToast(msg: 'Registered successfully');

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => login_new_full(),
            ),
          );
        } else {
          Fluttertoast.showToast(
            msg: data['status'] ?? 'Registration Failed',
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: "Server Error: ${response.statusCode}",
        );
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Connection Error: $e");
    }
  }

  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();

    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
        _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
        photo = _encodedImage.toString();
      });
    }
  }

  Future<void> _checkPermissionAndChooseImage() async {
    await Permission.photos.request();
    _chooseAndUploadImage();
  }
}