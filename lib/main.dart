import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const ClickMeApp());
}

class ClickMeApp extends StatelessWidget {
  const ClickMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Click Me App',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const ClickMeHome(),
    );
  }
}

class ClickMeHome extends StatefulWidget {
  const ClickMeHome({super.key});

  @override
  State<ClickMeHome> createState() => _ClickMeHomeState();
}

class _ClickMeHomeState extends State<ClickMeHome> {
  final List<String> messages = [
    "🎉 Hello!",
    "😎 Nice!",
    "🔥 Gwapa ko!",
    "😂 HAHA!",
    "🐱 Gwapa ka!",
    "👏 Gwapo ka!",
  ];

  String _displayMessage = "Press the button below 👇";

  void _showRandomMessage() {
    final random = Random();
    setState(() {
      _displayMessage = messages[random.nextInt(messages.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Click Me App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _displayMessage,
              style: const TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _showRandomMessage,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              ),
              child: const Text(
                "Click Me!",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
