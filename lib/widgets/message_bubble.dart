import 'package:flutter/material.dart';
import '../models/message.dart';

class MessageBubble extends StatelessWidget {

  final Message message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(8),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            message.author,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            message.message,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),

        ],
      ),
    );
  }
}