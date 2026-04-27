




import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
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
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AudioTranslateChat(title: 'Chat Home Page'),
    );
  }
}

class AudioTranslateChat extends StatefulWidget {
  const AudioTranslateChat({super.key, required this.title});
  final String title;

  @override
  State<AudioTranslateChat> createState() => AudioTranslateChatState();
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

class AudioTranslateChatState extends State<AudioTranslateChat> {
  String name = "";
  bool _isListening = false;
  bool isMuted = false;
  FlutterTts flutterTts = FlutterTts();
  late stt.SpeechToText _speech;
  final translator = GoogleTranslator();
  TextEditingController teMessage = TextEditingController();
  List<ChatMessage> messages = [];
  ScrollController _scrollController = ScrollController();
  String imgurl="";
  AudioTranslateChatState() {
    Timer.periodic(const Duration(seconds: 2), (_) {
      viewMessage();
    });
  }

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _initializeSpeech();
  }

  void _initializeSpeech() async {
    bool available = await _speech.initialize();
    if (!available) {
      print('Speech recognition not available');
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
    String message = teMessage.text.toString();
    if (message.isNotEmpty) {
      final pref = await SharedPreferences.getInstance();
      String url = '${pref.getString('url')}/chat_send/';
      var data = await http.post(Uri.parse(url), body: {
        'message': message,
        'from_id': pref.getString('lid').toString(),
        'to_id': pref.getString('did').toString(),
      });
      var jsondata = json.decode(data.body);
      if (jsondata['status'] == 'success') {
        teMessage.clear();
      }
    }
  }

  Future<void> viewMessage() async {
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
      var arr = jsondata["data"];
      List<ChatMessage> newMessages = [];
      for (var item in arr) {
        bool isReceiver = pref.getString("lid").toString() != item['from'].toString();
        newMessages.add(ChatMessage(
          messageContent: item['msg'],
          messageType: isReceiver ? "receiver" : "sender",
          mediaType: item['type'],
          isPlayed: false,
        ));
      }
      setState(() {
        messages = newMessages;
        _scrollToBottom();
      });
    } catch (e) {
      print("Error: " + e.toString());
    }
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 300), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void toggleMute() {
    setState(() {
      isMuted = !isMuted;
    });
  }

  Future<void> _startListening() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() {
          _isListening = true;
        });
        _speech.listen(
          onResult: (result) async {
            String recognizedText = result.recognizedWords;
            String translatedText =
                (await translator.translate(recognizedText, from: 'ml', to: 'en')).text;

            setState(() {
              teMessage.text = translatedText;
            });
          },
          localeId: "ml-IN", // Malayalam speech input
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(name, style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
            onPressed: toggleMute,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: messages.length,
              padding: EdgeInsets.only(top: 10, bottom: 10),
              itemBuilder: (context, index) {
                bool isReceived = messages[index].messageType == "receiver";
                return GestureDetector(
                  onTap: () {
                    if (isReceived && !messages[index].isPlayed) {
                      _speak(messages[index].messageContent);
                      setState(() {
                        messages[index].isPlayed = true;
                      });
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    alignment: isReceived ? Alignment.centerLeft : Alignment.centerRight,
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isReceived ? Colors.grey.shade300 : Colors.blue[300],
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                          bottomLeft: isReceived ? Radius.circular(0) : Radius.circular(12),
                          bottomRight: isReceived ? Radius.circular(12) : Radius.circular(0),
                        ),
                      ),
                      child: Text(
                        messages[index].messageContent,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(_isListening ? Icons.mic_off : Icons.mic),
                onPressed: _isListening ? _stopListening : _startListening,
              ),
              Expanded(child: TextField(controller: teMessage)),
              IconButton(icon: Icon(Icons.send), onPressed: sendTextMessage),
            ],
          ),
        ],
      ),
    );
  }
}
