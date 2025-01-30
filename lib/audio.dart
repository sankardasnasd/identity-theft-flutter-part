


import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;



import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_to_text.dart';

void main() {
  runApp(const MyChatApp());
}

class MyChatApp extends StatelessWidget {
  const MyChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AudioChat(title: 'Flutter Demo Home Page'),
    );
  }
}

class AudioChat extends StatefulWidget {
  const AudioChat({super.key, required this.title});

  final String title;

  @override
  State<AudioChat> createState() => _AudioChatState();
}

class ChatMessage {
  String messageContent;
  String messageType;
  String mediaType;

  ChatMessage({required this.messageContent, required this.messageType, required this.mediaType});
}

class _AudioChatState extends State<AudioChat> {
  String name = "";
  FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;
  String _audioPath = '';
  String imgurl = '';
  TextEditingController te_message = TextEditingController();
  File? _selectedFile;
  bool isTextMessage = true;
  late stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _answer = "";
  bool isListening = false; // Track whether listening is in progress
  FlutterTts flutterTts = FlutterTts();




  _AudioChatState() {

    Timer.periodic(Duration(seconds: 2), (_) {
      view_message();
    });
  }

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(text);
  }
  // Declare the variable at the class level
  String? _recordedAudio;

  @override
  void initState() {
    super.initState();
    requestMicrophonePermission();
    _initializeSpeech();
  }

  Future<void> requestMicrophonePermission() async {
    var status = await Permission.microphone.request();
    if (status.isDenied) {
      print("Microphone permission denied.");
    } else {
      print("Microphone permission granted.");
    }
  }

  void _initializeSpeech() async {
    bool available = await _speech.initialize(
      onStatus: (status) => print('Speech status: $status'),
      onError: (error) => print('Speech error: $error'),
    );
    if (!available) {
      print('Speech recognition not available on this device');
    }
  }

  void _startListening() async {
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(
          onResult: (result) {
            setState(() => _answer = result.recognizedWords);
          }
      );
    } else {
      print("Speech recognition not available");
    }
  }

  void _stopListening() {
    _speech.stop();
    setState(() => _isListening = false);
    print(_answer);
    te_message.text=_answer;

    // send_answer(_answer);
    // _nextQuestion();
  }




  List<ChatMessage> messages = [];


  Future<void> sendTextMessage() async {
    String message = te_message.text.toString();

    if (message.isNotEmpty) {
      final pref = await SharedPreferences.getInstance();
      String url = '${pref.getString('url')}/chat_send/';

      var data = await http.post(Uri.parse(url), body: {
        'message': message,
        'from_id': pref.getString('lid').toString(),
        'to_id': pref.getString('did').toString(),
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      if (status == 'success') {
        te_message.clear();
      }
    }
  }

  Future<void> sendFileMessage() async {
    if (_selectedFile != null) {
      final pref = await SharedPreferences.getInstance();
      String url = '${pref.getString('url')}/chat_send/';

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields['message'] = '';
      request.fields['from_id'] = pref.getString('lid').toString();
      request.fields['to_id'] = pref.getString('did').toString();
      request.files.add(await http.MultipartFile.fromPath('file', _selectedFile!.path));

      var response = await request.send();
      if (response.statusCode == 200) {
        setState(() {
          _selectedFile = null;
        });
      }
    }
  }

  Future<void> selectFile() async {
    // Request permission before selecting file for Android 11 and above
    await requestPermission();
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
      });
    }
  }

  // Request permission for Android 11 and above
  Future<void> requestPermission() async {
    if (await Permission.manageExternalStorage.request().isGranted) {
      // Permission granted
      print("Permission granted!");
    } else {
      // Permission denied
      print("Permission denied!");
    }
  }

  Future<void> view_message() async {
    final pref = await SharedPreferences.getInstance();
    name = pref.getString('name') ?? "User";
    imgurl=pref.getString('img_url') ?? "";
    try {
      String url = '${pref.getString('url')}/chat_view/';
      var data = await http.post(Uri.parse(url), body: {
        'from_id': pref.getString('lid').toString(),
        'to_id': pref.getString('did').toString(),
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];
      messages.clear();

      for (int i = 0; i < arr.length; i++) {
        if (pref.getString("lid").toString() == arr[i]['from'].toString()) {
          if(arr[i]['type']=='text') {
            messages.add(ChatMessage(messageContent: arr[i]['msg'],
                messageType: "sender",
                mediaType: arr[i]['type']));
          }
          else{
            messages.add(ChatMessage(messageContent:        imgurl+arr[i]['msg'],
                messageType: "sender",
                mediaType: arr[i]['type']));
          }
        } else {
          if(arr[i]['type']=='text') {
            messages.add(ChatMessage(messageContent: arr[i]['msg'],
                messageType: "receiver",
                mediaType: arr[i]['type']));
          }
          else
          {
            messages.add(ChatMessage(messageContent:imgurl+ arr[i]['msg'],
                messageType: "receiver",
                mediaType: arr[i]['type']));
          }
        }
      }

      if (mounted) {
        setState(() {
          messages = messages;
        });
      }
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(name, style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Stack(
        children: <Widget>[
          ListView.builder(
            itemCount: messages.length,
            shrinkWrap: true,
            padding: EdgeInsets.only(top: 10, bottom: 50),
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
                child: Align(
                  alignment: (messages[index].messageType == "receiver"
                      ? Alignment.topLeft
                      : Alignment.topRight),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: (messages[index].messageType == "receiver"
                          ? Colors.grey.shade200
                          : Colors.blue[200]),
                    ),

                    padding: EdgeInsets.all(16),

                    child:messages[index].mediaType == "text"?
                    InkWell(
                        onTap: () async {
                          // showDialog(context: context, builder: (context) => Image.network(messages[index].messageContent),);
                          // await flutterTts.setLanguage("ml-IN");
                          print(messages[index].messageContent);
                          await flutterTts.speak(messages[index].messageContent);
                        },
                        child:
                    Text(
                      messages[index].messageContent,
                      style: TextStyle(fontSize: 15),
                    ))
                        :

                    InkWell(
                      onTap: (){
                        showDialog(context: context, builder: (context) => Image.network(messages[index].messageContent),);
                      },
                      child: Padding(
                        padding: EdgeInsets.all(5),
                        child:
                        // Text(
                        //   messages[index].messageContent,
                        //   style: TextStyle(fontSize: 15),
                        // )
                      
                      
                        CircleAvatar(
                          backgroundImage: NetworkImage(messages[index].messageContent),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
              height: 60,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: selectFile,
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.cyan,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        Icons.attach_file,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (isListening) {
                        _stopListening(); // Stop listening
                      } else {
                        _startListening(); // Start listening
                      }
                      setState(() {
                        isListening = !isListening; // Toggle the listening state
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      backgroundColor: isListening ? Colors.red : Colors.green, // Toggle color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    child: Icon(
                      isListening ? Icons.stop : Icons.mic, // Toggle between stop and mic icons
                      color: Colors.white, // Set the icon color to white
                      size: 24, // Icon size
                    ),
                  ),

                  SizedBox(width: 15),
                  if (isTextMessage)
                    Expanded(
                      child: TextField(
                        controller: te_message,
                        decoration: InputDecoration(
                          hintText: "Write message...",
                          hintStyle: TextStyle(color: Colors.black54),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  SizedBox(width: 10),
                  IconButton(
                    icon: Icon(Icons.send, color: Colors.blue),
                    onPressed: () {
                      if (_selectedFile != null) {
                        sendFileMessage();
                      } else {
                        sendTextMessage();
                      }
                    },
                  ),


                ],
              ),

            ),
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     ElevatedButton(
          //       onPressed: _startListening,
          //       style: ElevatedButton.styleFrom(
          //         padding: const EdgeInsets.symmetric(
          //             vertical: 14, horizontal: 40), backgroundColor: Colors.green,
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(10),
          //         ),
          //       ),
          //       child: Text(
          //         "Start ",
          //         style: const TextStyle(fontSize: 16),
          //       ),
          //     ),
          //     ElevatedButton(
          //       onPressed:  _stopListening ,
          //       style: ElevatedButton.styleFrom(
          //         padding: const EdgeInsets.symmetric(
          //             vertical: 14, horizontal: 40), backgroundColor: Colors.red ,
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(10),
          //         ),
          //       ),
          //       child: Text(
          //         "Stop " ,
          //         style: const TextStyle(fontSize: 16),
          //       ),
          //     ),
          //
          //   ],
          // ),







          // ElevatedButton(
          //   onPressed: () {
          //     if (isListening) {
          //       _stopListening(); // Stop listening
          //     } else {
          //       _startListening(); // Start listening
          //     }
          //     setState(() {
          //       isListening = !isListening; // Toggle the listening state
          //     });
          //   },
          //   style: ElevatedButton.styleFrom(
          //     padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
          //     backgroundColor: isListening ? Colors.red : Colors.green, // Toggle color
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(10),
          //     ),
          //   ),
          //
          //   child: Text(
          //     isListening ? "Stop" : "Start", // Toggle text
          //     style: const TextStyle(fontSize: 16),
          //   ),
          // ),



        ],
      ),
    );
  }
}
