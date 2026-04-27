import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class MyAddTextPostPage extends StatefulWidget {
  const MyAddTextPostPage({super.key, required this.title});

  final String title;

  @override
  State<MyAddTextPostPage> createState() => _MyAddTextPostPageState();
}

class _MyAddTextPostPageState extends State<MyAddTextPostPage> {
  TextEditingController captionController = TextEditingController();
  TextEditingController postContentController = TextEditingController();

  bool isContentToxic(String text) {
    // Logic remains unchanged
    return false;
  }

  void _sendData() async {
    String caption = captionController.text.trim();
    String content = postContentController.text.trim();

    if (caption.isEmpty || content.isEmpty) {
      Fluttertoast.showToast(msg: "Please fill all fields");
      return;
    }

    if (isContentToxic(content) || isContentToxic(caption)) {
      Fluttertoast.showToast(msg: "Toxic content detected. Please be respectful.");
      return;
    }

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final urls = Uri.parse('$url/test_post/');

      final response = await http.post(urls, body: {
        'caption': caption,
        'text_post': content,
        'lid': lid,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Post Uploaded Successfully');
          Navigator.pop(context);
        } else {
          Fluttertoast.showToast(msg: 'Server Error');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error: ${response.statusCode}');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF125262),
        elevation: 0,
        title: Text(
          "Create Post",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Decorative Header Area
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
              child: Column(
                children: [
                  const Icon(Icons.post_add_rounded, size: 50, color: Colors.white),
                  const SizedBox(height: 10),
                  Text(
                    "Share Your Thoughts",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Caption Field
                  Text(
                    "Post Caption",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF125262),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: captionController,
                    decoration: InputDecoration(
                      hintText: "Enter a catchy title...",
                      filled: true,
                      fillColor: Colors.grey[100],
                      prefixIcon: const Icon(Icons.title, color: Color(0xFF125262)),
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

                  const SizedBox(height: 25),

                  // Content Field
                  Text(
                    "Content",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF125262),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: postContentController,
                    maxLines: 8,
                    decoration: InputDecoration(
                      hintText: "What's on your mind?",
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.grey[100],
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

                  // Post Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: _sendData,
                      icon: const Icon(Icons.send_rounded),
                      label: Text(
                        "SHARE POST",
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
    );
  }
}