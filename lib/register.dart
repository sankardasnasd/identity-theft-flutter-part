import 'dart:convert';
import 'dart:io';
import 'package:cybercrime/login.dart';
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
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyRegisterPage(title: 'Flutter Demo Home Page'),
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

// TextEditingController imagecontroller= TextEditingController();
  TextEditingController pincontroller = TextEditingController();
  TextEditingController postcotroller = TextEditingController();
  TextEditingController placecontroller = TextEditingController();

// TextEditingController gendercontroller= TextEditingController();
  TextEditingController dobcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();
  TextEditingController prefered_languagecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: namecontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'name'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty ||
                          !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                              .hasMatch(value)) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: emailcontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'email'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty ||
                          !RegExp(r"^[6789][0-9]{9}").hasMatch(value)) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: phonecontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'phone'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  if (_selectedImage != null) ...{
                    InkWell(
                      child: Image.file(
                        _selectedImage!,
                        height: 400,
                      ),
                      radius: 399,
                      onTap: _checkPermissionAndChooseImage,
                      // borderRadius: BorderRadius.all(Radius.circular(200)),
                    ),
                  } else ...{
                    // Image(image: NetworkImage(),height: 100, width: 70,fit: BoxFit.cover,),
                    InkWell(
                      onTap: _checkPermissionAndChooseImage,
                      child: Column(
                        children: [
                          Image(
                            image: NetworkImage(
                                'https://cdn.pixabay.com/photo/2017/11/10/05/24/select-2935439_1280.png'),
                            height: 200,
                            width: 200,
                          ),
                          Text('Select Image',
                              style: TextStyle(color: Colors.cyan))
                        ],
                      ),
                    ),
                  },
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty ||
                          !RegExp(r"^[6][0-9]{5}").hasMatch(value)) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: pincontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'pin'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: postcotroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'post'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: placecontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'place'),
                  ), SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: prefered_languagecontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'Language'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  RadioListTile(
                    value: "Male",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = "Male";
                      });
                    },
                    title: Text("Male"),
                  ),
                  RadioListTile(
                    value: "Female",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = "Female";
                      });
                    },
                    title: Text("Female"),
                  ),
                  RadioListTile(
                    value: "Other",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = "Other";
                      });
                    },
                    title: Text("Other"),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    onTap: () async {
                      // Set an initial date
                      DateTime initialDate = dobcontroller.text.isEmpty
                          ? DateTime.now()
                          : DateTime.parse(dobcontroller.text);

                      // Open a date picker with the initial date
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: initialDate,
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );

                      if (pickedDate != null) {
                        dobcontroller.text =
                            "${pickedDate.toLocal()}".split(' ')[0];
                      }
                    },
                    controller: dobcontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'dob  YYYY-MM-DD'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: passwordcontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(), hintText: 'password'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "please fill";
                      }
                      return null;
                    },
                    controller: confirmpasswordcontroller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'confirm password'),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        if (_selectedImage == null) {
                          Fluttertoast.showToast(msg: "Please Choose an Image");
                        } else if (formkey.currentState!.validate()) {
                          _send_data();
                        }
                      },
                      child: Text('register'))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _send_data() async {
    String name = namecontroller.text;
    String email = emailcontroller.text;
    String phone = phonecontroller.text.toString();
    // String image = imagecontroller.text;
    String pin = pincontroller.text.toString();
    String post = postcotroller.text;
    String place = placecontroller.text;
    String language=prefered_languagecontroller.text;
    // String gender=gendercontroller.text;
    String dob = dobcontroller.text.toString();
    String password = passwordcontroller.text.toString();
    String confirmpassword = confirmpasswordcontroller.text.toString();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/user_register/');
    try {
      final response = await http.post(urls, body: {
        'firstname': name,
        'email': email,
        'dateofbirth': dob,
        'country': place,
        'gender': gender,
        'phonenumber': phone,
        'prefered_language': language,
        'image': photo,
        'pin': pin,
        'post': post,
        'password': password,
        'confirmpassword': confirmpassword,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String lid = jsonDecode(response.body)['lid'].toString();
          sh.setString("lid", lid);
          Fluttertoast.showToast(msg: 'registered successfully');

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

  String photo = '';
  File? _selectedImage;
  String? _encodedImage;

  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
        _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
        photo = _encodedImage.toString();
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
