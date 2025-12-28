import 'package:flutter/material.dart';
import 'package:note_taking_app/widgets/BMICalculator.dart';
import 'package:note_taking_app/widgets/NoteApp.dart';

void main() {
  runApp(
    MaterialApp(
      home: const MyApp(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Note Taker', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.blueAccent,
        ),
        body: const NoteApp(),
      ),
    );
  }
}