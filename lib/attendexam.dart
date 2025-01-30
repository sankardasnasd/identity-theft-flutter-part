// //
// //
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:speech/user_home.dart';
// // import 'package:speech_to_text/speech_to_text.dart' as stt; // For speech-to-text
// // import 'dart:convert';
// //
// // class AttendExam extends StatefulWidget {
// //   const AttendExam({super.key, required this.title});
// //
// //   final String title;
// //
// //   @override
// //   State<AttendExam> createState() => _AttendExamState();
// // }
// //
// // class _AttendExamState extends State<AttendExam> {
// //   List<int> id_ = [];
// //   List<String> qus_ = [];
// //   List<String> type_ = [];
// //   int currentQuestionIndex = 0; // Track the current question
// //   late stt.SpeechToText _speech = stt.SpeechToText(); // Speech-to-text instance
// //   bool _isListening = false; // Track if listening
// //   String _answer = ""; // Store user's answer
// //
// //   _AttendExamState() {
// //     view_complaints();
// //   }
// //
// //   void view_complaints() async {
// //     List<int> id = <int>[];
// //     List<String> qus = <String>[];
// //     List<String> type = <String>[];
// //
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String urls = sh.getString('url').toString();
// //       String url = '$urls/user_view_questions';
// //       String eid = sh.getString("eid").toString();
// //
// //       var data = await http.post(Uri.parse(url), body: {"eid": eid});
// //       var jsondata = json.decode(data.body);
// //       var arr = jsondata["data"];
// //
// //       for (int i = 0; i < arr.length; i++) {
// //         id.add(arr[i]['id']);
// //         qus.add(arr[i]['type'].toString() == "Level 1"
// //             ? arr[i]['question'].toString()
// //             : urls + "/media/" + arr[i]['question'].toString());
// //         type.add(arr[i]['type'].toString());
// //       }
// //
// //       setState(() {
// //         id_ = id;
// //         qus_ = qus;
// //         type_ = type;
// //       });
// //     } catch (e) {
// //       print("Error: " + e.toString());
// //     }
// //   }
// // void send_answer(String ans) async {
// //
// //
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String urls = sh.getString('url').toString();
// //       String url = '$urls/user_send_answer';
// //       String eid = sh.getString("lid").toString();
// //       print("===========");
// //       print(id_);
// //       print(currentQuestionIndex);
// //       var data = await http.post(Uri.parse(url), body: {"lid": eid,'qid':id_[currentQuestionIndex-1].toString(),"ans":ans});
// //       var jsondata = json.decode(data.body);
// //       var arr = jsondata["data"];
// //
// //
// //     } catch (e) {
// //       print("Error: " + e.toString());
// //     }
// //   }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _speech.initialize(); // Initialize the speech recognizer
// //   }
// //
// //   void _startListening() async {
// //     bool available = await _speech.initialize();
// //     if (available) {
// //       setState(() => _isListening = true);
// //       _speech.listen(onResult: (result) {
// //         setState(() => {
// //           _answer = result.recognizedWords
// //
// //
// //         });
// //       });
// //
// //     }
// //     print("btn preced");
// //   }
// //
// //   void _stopListening() {
// //     _speech.stop();
// //     setState(() => _isListening = false);
// //     send_answer(_answer);
// //     print(_answer+"================");
// //     _nextQuestion();
// //   }
// //
// //   void _nextQuestion() {
// //     if (currentQuestionIndex < qus_.length - 1) {
// //       setState(() {
// //         currentQuestionIndex++;
// //         _answer = ""; // Clear previous answer
// //       });
// //     } else {
// //       Fluttertoast.showToast(msg: "Activity Completed");
// //       Navigator.push(context,
// //           MaterialPageRoute(builder: (context) => user_home(title: '')));
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async {
// //         return true;
// //       },
// //       child: Scaffold(
// //         appBar: AppBar(
// //           automaticallyImplyLeading: false,
// //           backgroundColor: Colors.blue,
// //           elevation: 0.0,
// //           leadingWidth: 0.0,
// //           title: Center(
// //             child: Text(
// //               'Question ${currentQuestionIndex + 1}/${qus_.length}',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 22.0,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //           ),
// //         ),
// //         body: Padding(
// //           padding: const EdgeInsets.all(16.0),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               type_[currentQuestionIndex] == "Level 1"
// //                   ? Text(
// //                 "Question: ${qus_[currentQuestionIndex]}",
// //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //               )
// //                   : Image.network(
// //                 qus_[currentQuestionIndex],
// //                 width: double.infinity,
// //                 height: 200,
// //                 fit: BoxFit.cover,
// //               ),
// //               SizedBox(height: 20),
// //               ElevatedButton(
// //                 onPressed: _isListening ? _stopListening : _startListening,
// //                 child: Text(_isListening ? "Stop Listening" : "Answer with Voice"),
// //               ),
// //               SizedBox(height: 10),
// //               // Text("Your Answer: $_answer"),
// //               // SizedBox(height: 20),
// //               // ElevatedButton(
// //               //   onPressed: _nextQuestion,
// //               //   child: Text("Next Question"),
// //               // ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _speech.stop();
// //     super.dispose();
// //   }
// // }
//
//
//
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:speech/user_home.dart';
// // import 'package:speech_to_text/speech_to_text.dart' as stt;
// // import 'dart:convert';
// //
// // class AttendExam extends StatefulWidget {
// //   const AttendExam({super.key, required this.title});
// //
// //   final String title;
// //
// //   @override
// //   State<AttendExam> createState() => _AttendExamState();
// // }
// //
// // class _AttendExamState extends State<AttendExam> {
// //   List<int> id_ = [];
// //   List<String> qus_ = [];
// //   List<String> type_ = [];
// //   int currentQuestionIndex = 0;
// //   late stt.SpeechToText _speech = stt.SpeechToText();
// //   bool _isListening = false;
// //   String _answer = "";
// //
// //   _AttendExamState() {
// //     view_complaints();
// //   }
// //
// //   void view_complaints() async {
// //     List<int> id = <int>[];
// //     List<String> qus = <String>[];
// //     List<String> type = <String>[];
// //
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String urls = sh.getString('url').toString();
// //       String url = '$urls/user_view_questions';
// //       String eid = sh.getString("eid").toString();
// //
// //       var data = await http.post(Uri.parse(url), body: {"eid": eid});
// //       var jsondata = json.decode(data.body);
// //       var arr = jsondata["data"];
// //
// //       for (int i = 0; i < arr.length; i++) {
// //         id.add(arr[i]['id']);
// //         qus.add(arr[i]['type'].toString() == "Level 1"
// //             ? arr[i]['question'].toString()
// //             : urls + "/media/" + arr[i]['question'].toString());
// //         type.add(arr[i]['type'].toString());
// //       }
// //
// //       setState(() {
// //         id_ = id;
// //         qus_ = qus;
// //         type_ = type;
// //       });
// //     } catch (e) {
// //       print("Error: " + e.toString());
// //     }
// //   }
// //
// //   void send_answer(String ans) async {
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String urls = sh.getString('url').toString();
// //       String url = '$urls/user_send_answer';
// //       String eid = sh.getString("lid").toString();
// //       await http.post(Uri.parse(url), body: {
// //         "lid": eid,
// //         'qid': id_[currentQuestionIndex - 1].toString(),
// //         "ans": ans
// //       });
// //     } catch (e) {
// //       print("Error: " + e.toString());
// //     }
// //   }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _speech.initialize();
// //   }
// //
// //   void _startListening() async {
// //
// //     bool available = await _speech.initialize();
// //     if (available) {
// //       setState(() => _isListening = true);
// //       _speech.listen(onResult: (result) {
// //         setState(() => _answer = result.recognizedWords);
// //       });
// //     }
// //   }
// //
// //   void _stopListening() {
// //     _speech.stop();
// //     setState(() => _isListening = false);
// //     send_answer(_answer);
// //     _nextQuestion();
// //   }
// //
// //   void _nextQuestion() {
// //     if (currentQuestionIndex < qus_.length - 1) {
// //       setState(() {
// //         currentQuestionIndex++;
// //         _answer = "";
// //       });
// //     } else {
// //       Fluttertoast.showToast(msg: "Activity Completed");
// //       Navigator.push(context,
// //           MaterialPageRoute(builder: (context) => user_home(title: '')));
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async => true,
// //       child: Scaffold(
// //         appBar: AppBar(
// //           automaticallyImplyLeading: false,
// //           backgroundColor: Colors.blueAccent,
// //           elevation: 0.0,
// //           title: Center(
// //             child: Text(
// //               'Question ${currentQuestionIndex + 1}/${qus_.length}',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 22.0,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ),
// //         ),
// //         body: Padding(
// //           padding: const EdgeInsets.all(20.0),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Card(
// //                 color: Colors.grey[200],
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(10),
// //                 ),
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(16.0),
// //                   child: type_[currentQuestionIndex] == "Level 1"
// //                       ? Text(
// //                     "Question: ${qus_[currentQuestionIndex]}",
// //                     style: TextStyle(
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.w500,
// //                       color: Colors.black87,
// //                     ),
// //                   )
// //                       : Image.network(
// //                     qus_[currentQuestionIndex],
// //                     width: double.infinity,
// //                     height: 200,
// //                     fit: BoxFit.cover,
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 30),
// //               Center(
// //                 child: ElevatedButton(
// //                   onPressed: _isListening ? _stopListening : _startListening,
// //                   style: ElevatedButton.styleFrom(
// //                     padding: const EdgeInsets.symmetric(
// //                         vertical: 14, horizontal: 40),
// //                     primary: _isListening ? Colors.red : Colors.green,
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(10),
// //                     ),
// //                   ),
// //                   child: Text(
// //                     _isListening ? "Stop Listening" : "Answer with Voice",
// //                     style: const TextStyle(fontSize: 16),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 20),
// //               // if (_answer.isNotEmpty)
// //                 Padding(
// //                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
// //                   child: Text(
// //                     "Your Answer: $_answer",
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       color: Colors.black87,
// //                       fontStyle: FontStyle.italic,
// //                     ),
// //                   ),
// //                 ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _speech.stop();
// //     super.dispose();
// //   }
// // }
//
//
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import 'dart:convert';

class AttendExam extends StatefulWidget {
  const AttendExam({super.key, required this.title});

  final String title;

  @override
  State<AttendExam> createState() => _AttendExamState();
}

class _AttendExamState extends State<AttendExam> {
  List<int> id_ = [];
  List<String> qus_ = [];
  List<String> type_ = [];
  int currentQuestionIndex = 0;
  late stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _answer = "";

  _AttendExamState() {
    view_complaints();
  }

  void view_complaints() async {
    List<int> id = <int>[];
    List<String> qus = <String>[];
    List<String> type = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String url = '$urls/user_view_questions';
      String eid = sh.getString("eid").toString();

      var data = await http.post(Uri.parse(url), body: {"eid": eid});
      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id']);
        qus.add(arr[i]['type'].toString() == "Level 1"
            ? arr[i]['question'].toString()
            : urls + "/media/" + arr[i]['question'].toString());
        type.add(arr[i]['type'].toString());
      }

      setState(() {
        id_ = id;
        qus_ = qus;
        type_ = type;
      });
    } catch (e) {
      print("Error: " + e.toString());
    }
  }

  void send_answer(String ans) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String url = '$urls/user_send_answer';
      String eid = sh.getString("lid").toString();
      await http.post(Uri.parse(url), body: {
        "lid": eid,
        'qid': id_[currentQuestionIndex - 1].toString(),
        "ans": ans
      });
    } catch (e) {
      print("Error: " + e.toString());
    }
  }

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
    send_answer(_answer);
    _nextQuestion();
  }

  void _nextQuestion() {
    if (currentQuestionIndex < qus_.length - 1) {
      setState(() {
        currentQuestionIndex++;
        _answer = "";
      });
    } else {
      Fluttertoast.showToast(msg: "Activity Completed");
      // Navigator.push(context,
      //     MaterialPageRoute(builder: (context) => user_home(title: '')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.blueAccent,
          elevation: 0.0,
          title: Center(
            child: Text(
              'Question ${currentQuestionIndex + 1}/${qus_.length}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: Colors.grey[200],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: type_[currentQuestionIndex] == "Level 1"
                      ? Text(
                    "Question: ${qus_[currentQuestionIndex]}",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  )
                      : Image.network(
                    qus_[currentQuestionIndex],
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: _startListening,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 40), backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                   "Answer with Voice",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
               ElevatedButton(
                  onPressed:  _stopListening ,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 40), backgroundColor: Colors.red ,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Stop Listening" ,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),

              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "Your Answer: $_answer",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _speech.stop();
    super.dispose();
  }
}
