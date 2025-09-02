import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'chat.dart';

class SpeechToTextDemo extends StatefulWidget {
  const SpeechToTextDemo({super.key});

  @override
  State<SpeechToTextDemo> createState() => _SpeechToTextDemoState();
}

class _SpeechToTextDemoState extends State<SpeechToTextDemo> {
  late SpeechToText speech;
  bool isListening = false;
  String recognizedText = '';

  /// Locale handling (just 2 options)
  String _selectedLocaleId = "en-US"; // default English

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
      localeId: _selectedLocaleId,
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
      speech.stop();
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
        title: const Text(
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Radio buttons for language
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Select Language:",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    RadioListTile<String>(
                      title: const Text("English"),
                      value: "en-US",
                      groupValue: _selectedLocaleId,
                      onChanged: (value) {
                        setState(() {
                          _selectedLocaleId = value!;
                        });
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text("Arabic"),
                      value: "ar-EG",
                      groupValue: _selectedLocaleId,
                      onChanged: (value) {
                        setState(() {
                          _selectedLocaleId = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),

              /// Pass selected locale to Chat
              Chat(
                speech: speech,
                selectedLocaleId: _selectedLocaleId,
              ),

              const SizedBox(height: 20),

              Text(recognizedText, style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 90),
              Text(
                speech.isListening ? "Listening..." : "Not Listening !!",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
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
      ),
    );
  }
}
