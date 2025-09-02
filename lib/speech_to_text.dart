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

  /// Locale handling (default English)
  String _selectedLocaleId = "en-US"; 
  String _selectedLanguage = "English";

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

  /// Show bottom sheet for language selection
  void _showLanguageSelection() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Select Language",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text("English"),
                onTap: () {
                  setState(() {
                    _selectedLocaleId = "en-US";
                    _selectedLanguage = "English";
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text("Arabic"),
                onTap: () {
                  setState(() {
                    _selectedLocaleId = "ar-EG";
                    _selectedLanguage = "Arabic";
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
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
              /// Pass selected locale to Chat
              Chat(
                speech: speech,
                selectedLocaleId: _selectedLocaleId,
              ),

              const SizedBox(height: 20),

              Text(
                "Language: $_selectedLanguage",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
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

      /// Floating Action Button for language selection
      floatingActionButton: FloatingActionButton(
        onPressed: _showLanguageSelection,
        backgroundColor: Colors.purple,
        child: const Icon(Icons.language, color: Colors.white),
      ),
    );
  }
}
