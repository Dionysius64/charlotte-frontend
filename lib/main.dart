import 'package:flutter/material.dart';
import 'widgets/chat_widget.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: "Charlotte Chat Prototype",

      theme: ThemeData.dark(),

      home: const Scaffold(
        body: Center(
          child: SizedBox(
            width: 400,
            height: 700,
            child: ChatWidget(
              conversationTitle: "Conversation",
            ),
          ),
        ),
      ),
    );
  }
}