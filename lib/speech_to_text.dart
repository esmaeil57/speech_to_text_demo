import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechToTextDemo extends StatefulWidget {
  const SpeechToTextDemo({super.key});

  @override
  State<SpeechToTextDemo> createState() => _SpeechToTextDemoState();
}

class _SpeechToTextDemoState extends State<SpeechToTextDemo> {
  late SpeechToText speech;
  bool isListening = false;
  String recognizedText = '';

  @override
  void initState() {
    super.initState();
    initSpeechToText();
  }

  Future<void> initSpeechToText() async {
    speech = SpeechToText();
    bool available = await speech.initialize();
    if (available) {
      setState(() {
        isListening = false;
      });
    }
  }

  void startListening() {
    speech.listen(
      onResult: (result) {
        setState(() {
          recognizedText = result.recognizedWords;
        });
      },
    );
    setState(() {
      isListening = true;
    });
  }

  void stopListening() {
    if (isListening) {
      setState(() {
        isListening = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Speech To Text",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(padding: EdgeInsets.all(20)),
            Text(recognizedText, style: TextStyle(fontSize: 24)),
            SizedBox(height: 90),
            Text(
             speech.isListening ? "Listening..." : "Not Listening !!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: speech.isListening ? stopListening : startListening,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                iconSize: 40,
              ),
              child: Icon(
                speech.isListening ? Icons.stop_sharp : Icons.mic_sharp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
