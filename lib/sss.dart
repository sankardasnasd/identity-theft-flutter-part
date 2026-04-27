import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Text to Speech',
      home: TextToSpeechScreen(),
    );
  }
}

class TextToSpeechScreen extends StatefulWidget {
  @override
  _TextToSpeechScreenState createState() => _TextToSpeechScreenState();
}

class _TextToSpeechScreenState extends State<TextToSpeechScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  final TextEditingController _textController = TextEditingController();
  final GoogleTranslator _translator = GoogleTranslator();
  String _translatedText = "";
  String _selectedLanguage = "en-US"; // Default Language

  @override
  void initState() {
    super.initState();
    _initializeTts();
  }

  // Initialize TTS settings
  void _initializeTts() {
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setVolume(1.0);
    _flutterTts.setPitch(1.0);
  }

  // Function to speak text
  Future<void> _speak(String text) async {
    if (text.isNotEmpty) {
      await _flutterTts.speak(text);
    }
  }

  // Function to stop speech
  Future<void> _stop() async {
    await _flutterTts.stop();
  }

  // Function to translate text
  Future<void> _translate(String text, String targetLang) async {
    if (text.isNotEmpty) {
      try {
        final translation = await _translator.translate(text, to: targetLang);
        setState(() {
          _translatedText = translation.text;
          _textController.text = _translatedText;
        });
      } catch (e) {
        print("Translation Error: $e");
      }
    }
  }

  // Function to change language for TTS
  Future<void> _changeLanguage(String language) async {
    try {
      await _flutterTts.setLanguage(language);
      setState(() {
        _selectedLanguage = language;
      });
    } catch (e) {
      print("Language Change Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Language Translator'
              '',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity, // Ensures full background visibility
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue.shade300, Colors.blue.shade800],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: 20), // Added space
                    TextField(
                      controller: _textController,
                      maxLines: 3, // Allows multiline input
                      decoration: InputDecoration(
                        labelText: 'Enter text to speak',
                        labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 30), // Increased spacing

                    _buildButton('Speak', () async {
                      await _speak(_textController.text);
                    }),
                    SizedBox(height: 15), // Vertical gap

                    _buildButton('Stop Speaking', _stop),
                    SizedBox(height: 15),

                    _buildButton('Translate in Malayalam', () async {
                      await _translate(_textController.text, "ml");
                      await _changeLanguage("ml-IN");
                    }),
                    SizedBox(height: 15),

                    _buildButton('Translate in Hindi', () async {
                      await _translate(_textController.text, "hi");
                      await _changeLanguage("hi-IN");
                    }),
                    SizedBox(height: 30), // More space before text
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable button widget
  Widget _buildButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _textController.dispose();
    super.dispose();
  }
}
