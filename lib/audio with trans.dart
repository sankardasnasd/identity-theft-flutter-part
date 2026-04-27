//
//
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;
// import 'package:translator/translator.dart';
//
// void main() {
//   runApp(const MyChatApp());
// }
//
// class MyChatApp extends StatelessWidget {
//   const MyChatApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Chat App',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const AudioTransalateChatsss(title: 'Chat Home Page'),
//     );
//   }
// }
//
// class AudioTransalateChatsss extends StatefulWidget {
//   const AudioTransalateChatsss({super.key, required this.title});
//   final String title;
//
//   @override
//   State<AudioTransalateChatsss> createState() => AudioTransalateChatsssState();
// }
//
// class ChatMessage {
//   String messageContent;
//   String messageType;
//   String mediaType;
//   bool isPlayed;
//
//   ChatMessage({
//     required this.messageContent,
//     required this.messageType,
//     required this.mediaType,
//     this.isPlayed = false,
//   });
// }
//
// class AudioTransalateChatsssState extends State<AudioTransalateChatsss> {
//   String name = "";
//   bool _isListening = false;
//   bool isMuted = false;
//   FlutterTts flutterTts = FlutterTts();
//   late stt.SpeechToText _speech;
//   final translator = GoogleTranslator();
//   TextEditingController teMessage = TextEditingController();
//   List<ChatMessage> messages = [];
//   ScrollController _scrollController = ScrollController();
//   String imgurl = "";
//   FlutterSoundRecorder _recorder = FlutterSoundRecorder();
//   bool _isRecording = false;
//   String _audioPath = '';
//   File? _selectedFile;
//   bool isTextMessage = true;
//   bool _isRecordingEnglish = false; // New state for English recording
//   bool isTranslatingToEnglish = true; // Flag for language direction
//
//   AudioTransalateChatsssState() {
//     Timer.periodic(const Duration(seconds: 2), (_) {
//       viewMessage();
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _speech = stt.SpeechToText();
//     _initializeSpeech();
//     requestMicrophonePermission();
//     _initializeRecorder();
//   }
//
//   void _initializeSpeech() async {
//     bool available = await _speech.initialize();
//     if (!available) {
//       print('Speech recognition not available');
//     }
//   }
//
//   Future<void> _initializeRecorder() async {
//     await _recorder.openRecorder();
//   }
//
//   Future<void> requestMicrophonePermission() async {
//     var status = await Permission.microphone.request();
//     if (status.isDenied) {
//       print("Microphone permission denied.");
//     } else {
//       print("Microphone permission granted.");
//     }
//   }
//
//   Future<void> _speak(String text) async {
//     if (!isMuted) {
//       await flutterTts.setLanguage("ml-IN");
//       await flutterTts.setPitch(1.0);
//       await flutterTts.speak(text);
//     }
//   }
//
//   Future<void> sendTextMessage() async {
//     String message = teMessage.text.toString();
//     if (message.isNotEmpty) {
//       final pref = await SharedPreferences.getInstance();
//       String url = '${pref.getString('url')}/chat_send/';
//       var data = await http.post(Uri.parse(url), body: {
//         'message': message,
//         'from_id': pref.getString('lid').toString(),
//         'to_id': pref.getString('did').toString(),
//       });
//       var jsondata = json.decode(data.body);
//       if (jsondata['status'] == 'success') {
//         teMessage.clear();
//       }
//     }
//   }
//
//   Future<void> sendFileMessage() async {
//     if (_selectedFile != null) {
//       final pref = await SharedPreferences.getInstance();
//       String url = '${pref.getString('url')}/chat_send/';
//       var request = http.MultipartRequest('POST', Uri.parse(url));
//       request.fields['message'] = '';
//       request.fields['from_id'] = pref.getString('lid').toString();
//       request.fields['to_id'] = pref.getString('did').toString();
//       request.files.add(await http.MultipartFile.fromPath('file', _selectedFile!.path));
//       var response = await request.send();
//       if (response.statusCode == 200) {
//         setState(() {
//           _selectedFile = null;
//         });
//       }
//     }
//   }
//
//   Future<void> viewMessage() async {
//     final pref = await SharedPreferences.getInstance();
//     name = pref.getString('name') ?? "User";
//     imgurl = pref.getString('img_url') ?? "";
//     try {
//       String url = '${pref.getString('url')}/chat_view/';
//       var data = await http.post(Uri.parse(url), body: {
//         'from_id': pref.getString('lid').toString(),
//         'to_id': pref.getString('did').toString(),
//       });
//       var jsondata = json.decode(data.body);
//       var arr = jsondata["data"];
//       List<ChatMessage> newMessages = [];
//       for (var item in arr) {
//         bool isReceiver = pref.getString("lid").toString() != item['from'].toString();
//         if(item['type']=='text') {
//         newMessages.add(ChatMessage(
//           messageContent: item['msg'],
//           messageType: isReceiver ? "receiver" : "sender",
//           mediaType: item['type'],
//           isPlayed: false,
//         ));}
//         else{
//           newMessages.add(ChatMessage(
//             messageContent:imgurl+ item['msg'],
//             messageType: isReceiver ? "receiver" : "sender",
//             mediaType: item['type'],
//             isPlayed: false,
//           ));
//         }
//       }
//       setState(() {
//         messages = newMessages;
//         _scrollToBottom();
//       });
//     } catch (e) {
//       print("Error: " + e.toString());
//     }
//   }
//
//   void _scrollToBottom() {
//     Future.delayed(Duration(milliseconds: 300), () {
//       _scrollController.animateTo(
//         _scrollController.position.maxScrollExtent,
//         duration: Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     });
//   }
//
//   void toggleMute() {
//     setState(() {
//       isMuted = !isMuted;
//     });
//   }
//
//   Future<void> _startListening() async {
//     isTranslatingToEnglish=true;
//     if (!_isListening) {
//       bool available = await _speech.initialize();
//       if (available) {
//         setState(() {
//           _isListening = true;
//         });
//         _speech.listen(
//           onResult: (result) async {
//             String recognizedText = result.recognizedWords;
//             String translatedText = isTranslatingToEnglish
//                 ? (await translator.translate(recognizedText, from: 'ml', to: 'en')).text
//                 : (await translator.translate(recognizedText, from: 'en', to: 'ml')).text;
//
//             setState(() {
//               teMessage.text = translatedText;
//             });
//           },
//           localeId: isTranslatingToEnglish ? "ml-IN" : "en-US",
//         );
//       }
//     }
//   }
//
//   void _stopListening() {
//     if (_isListening) {
//       _speech.stop();
//       setState(() {
//         _isListening = false;
//       });
//     }
//   }
//
//   Future<void> selectFile() async {
//     await requestPermission();
//     FilePickerResult? result = await FilePicker.platform.pickFiles();
//     if (result != null) {
//       setState(() {
//         _selectedFile = File(result.files.single.path!);
//       });
//     }
//   }
//
//   Future<void> requestPermission() async {
//     if (await Permission.manageExternalStorage.request().isGranted) {
//       print("Permission granted!");
//     } else {
//       print("Permission denied!");
//     }
//   }
//
//   Future<void> _startRecordingEnglish() async {
//     isTranslatingToEnglish=false;
//     // if (!_isRecordingEnglish) {
//     //   await _recorder.startRecorder(toFile: 'audio_english.mp3');
//     //   setState(() {
//     //     _isRecordingEnglish = true;
//     //   });
//     // }
//     if (!_isRecordingEnglish) {
//       bool available = await _speech.initialize();
//       if (available) {
//         setState(() {
//           _isListening = true;
//         });
//         _speech.listen(
//           onResult: (result) async {
//             String recognizedText = result.recognizedWords;
//             String translatedText = isTranslatingToEnglish
//                 ? (await translator.translate(recognizedText, from: 'ml', to: 'en')).text
//                 : (await translator.translate(recognizedText, from: 'en', to: 'ml')).text;
//
//             setState(() {
//               teMessage.text = translatedText;
//             });
//           },
//           localeId: isTranslatingToEnglish ? "ml-IN" : "en-US",
//         );
//       }
//     }
//   }
//
//   Future<void> _stopRecordingEnglish() async {
//     isTranslatingToEnglish=false;
//     // if (_isRecordingEnglish) {
//     //   String? path = await _recorder.stopRecorder();
//     //   setState(() {
//     //     _isRecordingEnglish = false;
//     //     _audioPath = path!;
//     //   });
//     //   _transcribeAndTranslateEnglish();
//     if (_isRecordingEnglish) {
//       _speech.stop();
//       setState(() {
//         _isListening = false;
//       });
//     }
//     }
//
//
//
//   Future<void> _transcribeAndTranslateEnglish() async {
//     if (_audioPath.isNotEmpty) {
//       bool available = await _speech.initialize();
//       if (available) {
//         _speech.listen(
//           onResult: (result) async {
//             String recognizedText = result.recognizedWords;
//             String translatedText = (await translator.translate(recognizedText, from: 'en', to: 'ml')).text;
//             setState(() {
//               teMessage.text = translatedText;
//             });
//           },
//           localeId: "en-US",
//           listenFor: Duration(seconds: 10),
//         );
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         title: Text(name, style: TextStyle(color: Colors.white)),
//         actions: [
//           IconButton(
//             icon: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
//             onPressed: toggleMute,
//           ),
//           IconButton(
//             icon: Icon(Icons.language),
//             onPressed: () {
//               setState(() {
//                 isTranslatingToEnglish = !isTranslatingToEnglish;
//               });
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               controller: _scrollController,
//               itemCount: messages.length,
//               padding: EdgeInsets.only(top: 10, bottom: 10),
//               itemBuilder: (context, index) {
//                 bool isReceived = messages[index].messageType == "receiver";
//                 return GestureDetector(
//                   onTap: () {
//                     if(messages[index].mediaType=="text") {
//                       if (isReceived && !messages[index].isPlayed) {
//                         _speak(messages[index].messageContent);
//                         setState(() {
//                           messages[index].isPlayed = true;
//                         });
//                       }
//                     }
//                     else
//                     {
//                       showDialog(context: context, builder: (context) => Image.network(messages[index].messageContent),);
//                     }
//                   },
//                   child: Container(
//                     margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//                     alignment: isReceived ? Alignment.centerLeft : Alignment.centerRight,
//                     child: Container(
//                       padding: EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: isReceived ? Colors.grey.shade300 : Colors.blue[300],
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(12),
//                           topRight: Radius.circular(12),
//                           bottomLeft: isReceived ? Radius.circular(0) : Radius.circular(12),
//                           bottomRight: isReceived ? Radius.circular(12) : Radius.circular(0),
//                         ),
//                       ),
//                       child: messages[index].mediaType == "text"
//                           ? Text(
//                         messages[index].messageContent,
//                         style: TextStyle(color: Colors.black),
//                       )
//                           : CircleAvatar(
//                         backgroundImage: NetworkImage(messages[index].messageContent),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Row(
//             children: [
//               IconButton(
//                 icon: Icon(Icons.attach_file),
//                 onPressed: selectFile,
//               ),
//               IconButton(
//                 icon: Icon(_isRecordingEnglish ? Icons.mic_off : Icons.mic),
//                 onPressed: _isRecordingEnglish
//                     ? _stopRecordingEnglish
//                     : _startRecordingEnglish,
//               ),
//               Expanded(child: TextField(controller: teMessage)),
//               IconButton(
//                 icon: Icon(_isListening ? Icons.mic_off : Icons.mic),
//                 onPressed: _isListening ? _stopListening : _startListening,
//               ),
//               IconButton(
//                 icon: Icon(Icons.send),
//                 onPressed: () {
//                   if (_selectedFile != null) {
//                     sendFileMessage();
//                   } else {
//                     sendTextMessage();
//                   }
//                 },
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }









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
import 'package:translator/translator.dart';

void main() {
  runApp(const MyChatApp());
}

class MyChatApp extends StatelessWidget {
  const MyChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AudioTransalateChatsss(title: 'Chat Home Page'),
    );
  }
}

class AudioTransalateChatsss extends StatefulWidget {
  const AudioTransalateChatsss({super.key, required this.title});
  final String title;

  @override
  State<AudioTransalateChatsss> createState() =>
      AudioTransalateChatsssState();
}

class ChatMessage {
  String messageContent;
  String messageType;
  String mediaType;
  bool isPlayed;

  ChatMessage({
    required this.messageContent,
    required this.messageType,
    required this.mediaType,
    this.isPlayed = false,
  });
}

class AudioTransalateChatsssState extends State<AudioTransalateChatsss> {
  String name = "";
  bool _isListening = false;
  bool isMuted = false;

  FlutterTts flutterTts = FlutterTts();
  late stt.SpeechToText _speech;
  final translator = GoogleTranslator();

  TextEditingController teMessage = TextEditingController();
  List<ChatMessage> messages = [];
  ScrollController _scrollController = ScrollController();

  String imgurl = "";
  FlutterSoundRecorder _recorder = FlutterSoundRecorder();

  String _audioPath = '';
  File? _selectedFile;

  bool _isRecordingEnglish = false;
  bool isTranslatingToEnglish = true;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _speech = stt.SpeechToText();
    _initializeSpeech();
    requestMicrophonePermission();
    _initializeRecorder();

    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      viewMessage();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    teMessage.dispose();
    _scrollController.dispose();
    _recorder.closeRecorder();
    flutterTts.stop();
    super.dispose();
  }

  void _initializeSpeech() async {
    bool available = await _speech.initialize();
    if (!available) {
      print('Speech recognition not available');
    }
  }

  Future<void> _initializeRecorder() async {
    await _recorder.openRecorder();
  }

  Future<void> requestMicrophonePermission() async {
    var status = await Permission.microphone.request();
    if (status.isDenied) {
      print("Microphone permission denied.");
    } else {
      print("Microphone permission granted.");
    }
  }

  Future<void> _speak(String text) async {
    if (!isMuted) {
      await flutterTts.setLanguage("ml-IN");
      await flutterTts.setPitch(1.0);
      await flutterTts.speak(text);
    }
  }

  Future<void> sendTextMessage() async {
    String message = teMessage.text.trim();

    if (message.isEmpty) {
      return;
    }

    final pref = await SharedPreferences.getInstance();
    String url = '${pref.getString('url')}/chat_send/';

    var data = await http.post(
      Uri.parse(url),
      body: {
        'message': message,
        'from_id': pref.getString('lid').toString(),
        'to_id': pref.getString('did').toString(),
      },
    );

    var jsondata = json.decode(data.body);

    if (jsondata['status'] == 'success') {
      teMessage.clear(); // ✅ clears TextField after successful send
      viewMessage();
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

      request.files.add(
        await http.MultipartFile.fromPath('file', _selectedFile!.path),
      );

      var response = await request.send();

      if (response.statusCode == 200) {
        setState(() {
          _selectedFile = null;
        });

        teMessage.clear(); // ✅ also clears after file send
        viewMessage();
      }
    }
  }

  Future<void> viewMessage() async {
    final pref = await SharedPreferences.getInstance();

    name = pref.getString('name') ?? "User";
    imgurl = pref.getString('img_url') ?? "";

    try {
      String url = '${pref.getString('url')}/chat_view/';

      var data = await http.post(
        Uri.parse(url),
        body: {
          'from_id': pref.getString('lid').toString(),
          'to_id': pref.getString('did').toString(),
        },
      );

      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      List<ChatMessage> newMessages = [];

      for (var item in arr) {
        bool isReceiver =
            pref.getString("lid").toString() != item['from'].toString();

        if (item['type'] == 'text') {
          newMessages.add(
            ChatMessage(
              messageContent: item['msg'],
              messageType: isReceiver ? "receiver" : "sender",
              mediaType: item['type'],
              isPlayed: false,
            ),
          );
        } else {
          newMessages.add(
            ChatMessage(
              messageContent: imgurl + item['msg'],
              messageType: isReceiver ? "receiver" : "sender",
              mediaType: item['type'],
              isPlayed: false,
            ),
          );
        }
      }

      if (mounted) {
        setState(() {
          messages = newMessages;
        });

        _scrollToBottom();
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void toggleMute() {
    setState(() {
      isMuted = !isMuted;
    });
  }

  Future<void> _startListening() async {
    isTranslatingToEnglish = true;

    if (!_isListening) {
      bool available = await _speech.initialize();

      if (available) {
        setState(() {
          _isListening = true;
        });

        _speech.listen(
          onResult: (result) async {
            String recognizedText = result.recognizedWords;

            String translatedText = isTranslatingToEnglish
                ? (await translator.translate(
              recognizedText,
              from: 'ml',
              to: 'en',
            ))
                .text
                : (await translator.translate(
              recognizedText,
              from: 'en',
              to: 'ml',
            ))
                .text;

            setState(() {
              teMessage.text = translatedText;
              teMessage.selection = TextSelection.fromPosition(
                TextPosition(offset: teMessage.text.length),
              );
            });
          },
          localeId: isTranslatingToEnglish ? "ml-IN" : "en-US",
        );
      }
    }
  }

  void _stopListening() {
    if (_isListening) {
      _speech.stop();

      setState(() {
        _isListening = false;
      });
    }
  }

  Future<void> selectFile() async {
    await requestPermission();

    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> requestPermission() async {
    if (await Permission.manageExternalStorage.request().isGranted) {
      print("Permission granted!");
    } else {
      print("Permission denied!");
    }
  }

  Future<void> _startRecordingEnglish() async {
    isTranslatingToEnglish = false;

    if (!_isRecordingEnglish) {
      bool available = await _speech.initialize();

      if (available) {
        setState(() {
          _isRecordingEnglish = true;
        });

        _speech.listen(
          onResult: (result) async {
            String recognizedText = result.recognizedWords;

            String translatedText = isTranslatingToEnglish
                ? (await translator.translate(
              recognizedText,
              from: 'ml',
              to: 'en',
            ))
                .text
                : (await translator.translate(
              recognizedText,
              from: 'en',
              to: 'ml',
            ))
                .text;

            setState(() {
              teMessage.text = translatedText;
              teMessage.selection = TextSelection.fromPosition(
                TextPosition(offset: teMessage.text.length),
              );
            });
          },
          localeId: isTranslatingToEnglish ? "ml-IN" : "en-US",
        );
      }
    }
  }

  Future<void> _stopRecordingEnglish() async {
    if (_isRecordingEnglish) {
      _speech.stop();

      setState(() {
        _isRecordingEnglish = false;
      });
    }
  }

  Future<void> _transcribeAndTranslateEnglish() async {
    if (_audioPath.isNotEmpty) {
      bool available = await _speech.initialize();

      if (available) {
        _speech.listen(
          onResult: (result) async {
            String recognizedText = result.recognizedWords;

            String translatedText = (await translator.translate(
              recognizedText,
              from: 'en',
              to: 'ml',
            ))
                .text;

            setState(() {
              teMessage.text = translatedText;
            });
          },
          localeId: "en-US",
          listenFor: const Duration(seconds: 10),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          name,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isMuted ? Icons.volume_off : Icons.volume_up,
              color: Colors.white,
            ),
            onPressed: toggleMute,
          ),
          IconButton(
            icon: const Icon(Icons.language, color: Colors.white),
            onPressed: () {
              setState(() {
                isTranslatingToEnglish = !isTranslatingToEnglish;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: messages.length,
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              itemBuilder: (context, index) {
                bool isReceived =
                    messages[index].messageType == "receiver";

                return GestureDetector(
                  onTap: () {
                    if (messages[index].mediaType == "text") {
                      if (isReceived && !messages[index].isPlayed) {
                        _speak(messages[index].messageContent);

                        setState(() {
                          messages[index].isPlayed = true;
                        });
                      }
                    } else {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          child: Image.network(
                            messages[index].messageContent,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 10,
                    ),
                    alignment: isReceived
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isReceived
                            ? Colors.grey.shade300
                            : Colors.blue[300],
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(12),
                          topRight: const Radius.circular(12),
                          bottomLeft: isReceived
                              ? const Radius.circular(0)
                              : const Radius.circular(12),
                          bottomRight: isReceived
                              ? const Radius.circular(12)
                              : const Radius.circular(0),
                        ),
                      ),
                      child: messages[index].mediaType == "text"
                          ? Text(
                        messages[index].messageContent,
                        style: const TextStyle(color: Colors.black),
                      )
                          : CircleAvatar(
                        backgroundImage: NetworkImage(
                          messages[index].messageContent,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (_selectedFile != null)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  const Icon(Icons.attach_file),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _selectedFile!.path.split('/').last,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      setState(() {
                        _selectedFile = null;
                      });
                    },
                  ),
                ],
              ),
            ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  onPressed: selectFile,
                ),

                IconButton(
                  icon: Icon(
                    _isRecordingEnglish ? Icons.mic_off : Icons.mic,
                  ),
                  onPressed: _isRecordingEnglish
                      ? _stopRecordingEnglish
                      : _startRecordingEnglish,
                ),

                Expanded(
                  child: TextField(
                    controller: teMessage,
                    decoration: const InputDecoration(
                      hintText: "Type message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),

                IconButton(
                  icon: Icon(_isListening ? Icons.mic_off : Icons.mic),
                  onPressed: _isListening ? _stopListening : _startListening,
                ),

                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () async {
                    if (_selectedFile != null) {
                      await sendFileMessage();
                    } else {
                      await sendTextMessage();
                    }

                    // ✅ Extra safety clear
                    teMessage.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}