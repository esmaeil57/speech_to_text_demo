import 'package:flutter/material.dart';
import 'package:speech_to_text_demo/speech_to_text.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Speech To Text Demo',
      home: SpeechToTextDemo(),
    );
  }
}
