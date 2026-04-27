import 'dart:convert';
import 'package:cybercrime/home.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Review System',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF125262)),
        useMaterial3: true,
      ),
      home: const MyReviewPageIns(title: 'Feedback'),
    );
  }
}

class MyReviewPageIns extends StatefulWidget {
  const MyReviewPageIns({super.key, required this.title});
  final String title;

  @override
  State<MyReviewPageIns> createState() => _MyReviewPageInsState();
}

class _MyReviewPageInsState extends State<MyReviewPageIns> {
  String _rating = "2.0";
  TextEditingController reviewController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF125262),
        title: Text(
          "Rate Your Experience",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Section with curved background
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(bottom: 40, top: 20),
                decoration: const BoxDecoration(
                  color: Color(0xFF125262),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.rate_review_outlined, size: 70, color: Colors.white),
                    const SizedBox(height: 10),
                    Text(
                      "Your opinion matters!",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Text(
                      "Tell us how we are doing",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                child: Column(
                  children: [
                    // Rating Section Card
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Overall Rating",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF125262),
                            ),
                          ),
                          const SizedBox(height: 15),
                          RatingBar.builder(
                            initialRating: 2,
                            minRating: 1,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemSize: 40,
                            itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                            itemBuilder: (context, _) => const Icon(
                              Icons.star_rounded,
                              color: Colors.amber,
                            ),
                            onRatingUpdate: (rating) {
                              setState(() {
                                _rating = rating.toString();
                              });
                            },
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "$_rating / 5.0",
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Review Text Field
                    TextFormField(
                      controller: reviewController,
                      maxLines: 5,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        labelText: "Detailed Review",
                        alignLabelWithHint: true,
                        hintText: "Write your feedback here...",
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
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter some feedback';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 40),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF125262),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                        ),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            _submitData();
                          }
                        },
                        child: Text(
                          "SUBMIT FEEDBACK",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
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

  // Extracted logic to keep the build method clean
  void _submitData() async {
    String review = reviewController.text.toString();
    String rating = _rating;
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/user_review_rating/');
    try {
      final response = await http.post(urls, body: {
        'review': review,
        'rating': rating,
        'lid': lid,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Thank you for your review!');
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => HomeNewPage(title: "Home"),
              ));
        } else {
          Fluttertoast.showToast(msg: 'Failed to send review');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}