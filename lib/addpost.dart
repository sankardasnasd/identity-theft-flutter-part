import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyAddpostPage(title: 'Flutter Demo Home Page'),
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

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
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
                TextField(
                  controller: captioncontroller,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(), hintText: 'Caption'),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                    onPressed: () {
                      _send_data();
                    },
                    child: Text('Post'))
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _send_data() async {
    String caption = captioncontroller.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    // String lid = jsonDecode(response.body)['lid'];
    String lid = sh
        .getString(
          "lid",
        )
        .toString();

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
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomeNewPage(title: "Home"),
              ));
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

  File? _selectedImage;
  String? _encodedImage;

  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
    );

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
