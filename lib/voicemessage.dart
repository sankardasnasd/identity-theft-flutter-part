import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ChatPage extends StatefulWidget {
  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final FlutterSoundPlayer _player = FlutterSoundPlayer();

  bool isRecording = false;
  bool isPlaying = false;
  List<String> recordedFiles = [];
  int? currentlyPlayingIndex;

  @override
  void initState() {
    super.initState();
    initializeRecorderAndPlayer();
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    _player.closePlayer();
    super.dispose();
  }

  Future<void> initializeRecorderAndPlayer() async {
    var micPermissionStatus = await Permission.microphone.request();
    var storagePermissionStatus = await Permission.storage.request();

    if (micPermissionStatus.isGranted && storagePermissionStatus.isGranted) {
      await _recorder.openRecorder();
      await _player.openPlayer();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Permissions not granted")),
      );
    }
  }

  Future<void> startRecording() async {
    if (!_recorder.isRecording) {
      final directory = await getApplicationDocumentsDirectory();
      String filePath =
          '${directory.path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';
      await _recorder.startRecorder(toFile: filePath);
      setState(() {
        isRecording = true;
      });
    }
  }

  Future<void> stopRecording() async {
    if (_recorder.isRecording) {
      final filePath = await _recorder.stopRecorder();
      if (filePath != null) {
        setState(() {
          isRecording = false;
          recordedFiles.add(filePath); // Add the new recording to the list
        });
      }
    }
  }

  Future<void> playAudio(String filePath, int index) async {
    if (_player.isStopped) {
      await _player.startPlayer(fromURI: filePath, whenFinished: () {
        setState(() {
          isPlaying = false;
          currentlyPlayingIndex = null;
        });
      });
      setState(() {
        isPlaying = true;
        currentlyPlayingIndex = index;
      });
    } else if (_player.isPlaying && currentlyPlayingIndex == index) {
      await _player.stopPlayer();
      setState(() {
        isPlaying = false;
        currentlyPlayingIndex = null;
      });
    }
  }

  Future<void> stopAudio() async {
    if (_player.isPlaying) {
      await _player.stopPlayer();
      setState(() {
        isPlaying = false;
        currentlyPlayingIndex = null;
      });
    }
  }

  void deleteAudio(int index) {
    setState(() {
      recordedFiles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Audio Chat Page"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: recordedFiles.length,
              itemBuilder: (context, index) {
                final filePath = recordedFiles[index];
                return ListTile(
                  leading: Icon(Icons.audiotrack),
                  title: Text("Recording ${index + 1}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          currentlyPlayingIndex == index && isPlaying
                              ? Icons.stop
                              : Icons.play_arrow,
                        ),
                        onPressed: () => playAudio(filePath, index),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteAudio(index),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Type a message",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                GestureDetector(
                  onTap: isRecording ? stopRecording : startRecording,
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: isRecording ? Colors.red : Colors.cyan,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Icon(
                      isRecording ? Icons.stop : Icons.mic,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: ChatPage(),
  ));
}
