import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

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

  List<Message> messages = [];

  final TextEditingController textController = TextEditingController();

  Timer? pollingTimer;

  final int pollingIntervalMs = 2000; // configurable later

  String? lastTimestamp;

  @override
  void initState() {
    super.initState();

    conversationLabel = widget.conversationTitle;

    startPolling();
  }

  @override
  void dispose() {
    pollingTimer?.cancel();
    textController.dispose();
    super.dispose();
  }

  // -------------------------
  // POLLING
  // -------------------------

  void startPolling() {
    pollingTimer = Timer.periodic(
      Duration(milliseconds: pollingIntervalMs),
      (_) => fetchMessages(),
    );
  }

  Future<void> fetchMessages() async {

    try {

      final uri = Uri.parse(
        "http://127.0.0.1:8000/messages"
      ).replace(queryParameters: {
        if (lastTimestamp != null) "last_timestamp": lastTimestamp!
      });

      final response = await http.get(uri);

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);
        final List newMessages = data["messages"];

        if (newMessages.isNotEmpty) {

          setState(() {

            for (var m in newMessages) {
              final msg = Message.fromJson(m);
              messages.add(msg);
              lastTimestamp = msg.timestamp;
            }

          });

          logger.info("RECV → ${newMessages.length} messages");

        }

      } else {
        logger.error("Polling failed: ${response.statusCode}");
      }

    } catch (e) {
      logger.error("Polling error: $e");
    }
  }

  // -------------------------
  // SEND MESSAGE
  // -------------------------

  Future<void> sendMessage() async {

    final text = textController.text.trim();

    if (text.isEmpty) return;

    try {

      final url = Uri.parse("http://127.0.0.1:8000/send_message");

      final body = jsonEncode({
        "author": "Client",
        "message": text,
        "timestamp": DateTime.now().toIso8601String(),
        "emotion": 0,
      });

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      if (response.statusCode == 200) {

        logger.info("SEND → author=Client | message=$text | emotion=0");

        textController.clear(); // clear input

      } else {
        logger.error("Send failed: ${response.statusCode}");
      }

    } catch (e) {
      logger.error("Send error: $e");
    }
  }

  void onSendPressed() {
    final text = textController.text.trim();

    if (text.isEmpty) {
      logger.info("SEND blocked: empty message");
      return;
    }

    sendMessage();
  }

  // -------------------------
  // UI
  // -------------------------

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        // HEADER
        Container(
          padding: const EdgeInsets.all(10),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                conversationLabel,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Container(
                width: 120,
                height: 120,
                color: Colors.grey,
                child: const Icon(Icons.person),
              ),
            ],
          ),
        ),

        // CHAT AREA
        Expanded(
          child: MessageList(messages: messages),
        ),

        // INPUT ROW
        Container(
          padding: const EdgeInsets.all(10),

          child: Row(
            children: [

              // TEXT INPUT
              Expanded(
                child: TextField(
                  controller: textController,

                  decoration: const InputDecoration(
                    hintText: "Type a message...",
                  ),

                  // ✅ ENTER KEY SUPPORT
                  onSubmitted: (_) {
                    onSendPressed();
                  },

                  textInputAction: TextInputAction.send,
                ),
              ),

              const SizedBox(width: 10),

              // SEND BUTTON
              ElevatedButton(
                onPressed: onSendPressed,
                child: const Text("SEND"),
              ),

            ],
          ),
        ),

      ],
    );
  }
}