import 'dart:convert';
import 'dart:io';

import 'package:cybercrime/uerviewownpost.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cybercrime Portal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF125262)),
        useMaterial3: true,
      ),
      home: const MyAddpostPage(title: 'Create Media Post'),
    );
  }
}

class MyAddpostPage extends StatefulWidget {
  const MyAddpostPage({super.key, required this.title});
  final String title;

  @override
  State<MyAddpostPage> createState() => _MyAddpostPageState();
}

class _MyAddpostPageState extends State<MyAddpostPage> {
  TextEditingController captioncontroller = TextEditingController();
  String post = '';

  File? _selectedImage;
  String? _encodedImage;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          foregroundColor: Colors.white,
          backgroundColor: const Color(0xFF125262),
          elevation: 0,
          title: Text(
            widget.title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Header Decoration
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(bottom: 30, top: 10),
                decoration: const BoxDecoration(
                  color: Color(0xFF125262),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.camera_enhance_rounded, size: 50, color: Colors.white),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Media Upload",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF125262),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),

                    /// MODERN IMAGE PICKER
                    GestureDetector(
                      onTap: _checkPermissionAndChooseImage,
                      child: Container(
                        height: 250,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade300, width: 2),
                        ),
                        child: _selectedImage != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.file(
                            _selectedImage!,
                            fit: BoxFit.cover,
                          ),
                        )
                            : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: const Color(0xFF125262).withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.add_a_photo,
                                  size: 40, color: Color(0xFF125262)),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "Tap to select a photo",
                              style: GoogleFonts.poppins(
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Text(
                              "Supports JPG, PNG",
                              style: TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      "Caption",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF125262),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),

                    /// REFINED CAPTION FIELD
                    TextField(
                      controller: captioncontroller,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: 'What is this post about?',
                        filled: true,
                        fillColor: Colors.grey[100],
                        prefixIcon: const Icon(Icons.description_outlined, color: Color(0xFF125262)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Color(0xFF125262), width: 1.5),
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// GRADIENT POST BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton.icon(
                        onPressed: _send_data,
                        icon: const Icon(Icons.cloud_upload_rounded),
                        label: Text(
                          'PUBLISH POST',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF125262),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- LOGIC SECTION (KEPT UNCHANGED) ---

  void _send_data() async {
    String caption = captioncontroller.text;

    if (_selectedImage == null) {
      Fluttertoast.showToast(msg: "Please select an image first");
      return;
    }

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString("lid").toString();

    final urls = Uri.parse('$url/useraddpost/');
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
        'newpost': post,
        'caption': caption,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: "Posted successfully");
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MyViewOwnPostPage(),
            ),
          );
        } else {
          Fluttertoast.showToast(msg: 'Fake Image Detected');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
        _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
        post = _encodedImage.toString();
      });
    }
  }

  Future<void> _checkPermissionAndChooseImage() async {
    final PermissionStatus status = await Permission.mediaLibrary.request();
    if (status.isGranted) {
      _chooseAndUploadImage();
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text('Permission Denied'),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          content: const Text(
            'Please go to app settings and grant permission to choose an image.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }
}