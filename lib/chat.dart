import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class Chat extends StatefulWidget {
  final SpeechToText speech;
  final String? selectedLocaleId;

  const Chat({
    super.key,
    required this.speech,
    required this.selectedLocaleId,
  });

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  bool isListening = false;
  String recognizedText = '';
  final TextEditingController _controller = TextEditingController();
  final List<String> messages = [];

  void startListening() {
    widget.speech.listen(
      localeId: widget.selectedLocaleId,
      onResult: (result) {
        setState(() {
          recognizedText = result.recognizedWords;
          _controller.text = recognizedText;
        });
      },
    );
    setState(() {
      isListening = true;
    });
  }

  void stopListening() {
    if (isListening) {
      widget.speech.stop();
      setState(() {
        isListening = false;
      });
    }
  }

  void sendMessage() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        messages.add(_controller.text.trim());
        _controller.clear();
        recognizedText = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Display messages above input
        ...messages.map((msg) => Container(
              margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(msg, style: const TextStyle(fontSize: 16)),
            )),

        const SizedBox(height: 10),

        Row(
          children: [
            /// Expanded TextField
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 10.0),
                child: TextField(
                  controller: _controller,
                  onChanged: (value) {
                    setState(() {
                      recognizedText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Type your text here...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ),
            ),

            /// Mic / Send Button
            Padding(
              padding: const EdgeInsets.only(right: 15.0),
              child: GestureDetector(
                onTap: _controller.text.trim().isNotEmpty
                    ? sendMessage
                    : (widget.speech.isListening ? stopListening : startListening),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Colors.purple,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _controller.text.trim().isNotEmpty
                        ? Icons.send
                        : (widget.speech.isListening ? Icons.stop : Icons.mic),
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
