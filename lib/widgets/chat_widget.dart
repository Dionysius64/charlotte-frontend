import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/message.dart';
import '../utils/app_logger.dart';
import 'message_list.dart';

class ChatWidget extends StatefulWidget {

  final String conversationTitle;

  const ChatWidget({
    super.key,
    required this.conversationTitle,
  });

  @override
  State<ChatWidget> createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {

  late String conversationLabel;

  int avatarIndex = 0;

  List<Message> messages = [
    Message(author: "System", message: "Chat initialized"),
  ];

  @override
  void initState() {
    super.initState();

    conversationLabel = widget.conversationTitle;

    fetchAvatar();
  }

  /// Fetch avatar index from backend
  Future<void> fetchAvatar() async {

    try {

      final url = Uri.parse("http://127.0.0.1:8000/avatar");

      final response = await http.get(url);

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        setState(() {
          avatarIndex = data["avatar_index"];
        });

        logger.i("Avatar updated: $avatarIndex");

      } else {

        logger.e("Avatar fetch failed: ${response.statusCode}");

      }

    } catch (e) {

      logger.e("Avatar fetch error: $e");

    }

  }

  /// Fetch next message from backend
  Future<void> fetchMessage() async {

    try {

      final url = Uri.parse("http://127.0.0.1:8000/next_message");

      final response = await http.get(url);

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        setState(() {

          messages.add(
            Message.fromJson(data),
          );

        });

        logger.i("Message received: ${data["message"]}");

      } else {

        logger.e("Message fetch failed: ${response.statusCode}");

      }

    } catch (e) {

      logger.e("Message fetch error: $e");

    }

  }

  void onButtonClick() {

    logger.i("Button pressed");

    fetchMessage();
    fetchAvatar();

  }

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        /// Header
        Container(
          padding: const EdgeInsets.all(10),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              /// Conversation label
              Text(
                conversationLabel,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// Avatar image
              Container(
                width: 120,
                height: 120,

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white30),
                ),

                child: Image.asset(
                  "assets/avatars/avatar$avatarIndex.png",
                  fit: BoxFit.cover,
                ),
              ),

            ],
          ),
        ),

        /// Chat area
        Expanded(
          child: MessageList(messages: messages),
        ),

        /// Bottom button
        Container(
          alignment: Alignment.bottomRight,
          padding: const EdgeInsets.all(12),

          child: ElevatedButton(
            onPressed: onButtonClick,
            child: const Text("Add Message"),
          ),
        ),

      ],
    );
  }
}