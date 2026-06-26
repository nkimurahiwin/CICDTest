import 'package:flutter/material.dart';

import 'pages/chat_page.dart';

void main() {
  runApp(const QaChatApp());
}

class QaChatApp extends StatelessWidget {
  const QaChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QA Chat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ChatPage(),
    );
  }
}