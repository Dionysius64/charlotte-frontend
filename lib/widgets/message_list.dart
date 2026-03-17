import 'package:flutter/material.dart';
import '../models/message.dart';
import 'message_bubble.dart';

class MessageList extends StatelessWidget {

  final List<Message> messages;

  const MessageList({
    super.key,
    required this.messages,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      color: Colors.black12,

      child: ListView.builder(
        itemCount: messages.length,

        itemBuilder: (context, index) {

          return MessageBubble(
            message: messages[index],
          );

        },
      ),
    );
  }
}