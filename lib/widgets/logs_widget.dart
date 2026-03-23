import 'package:flutter/material.dart';
import '../utils/app_logger.dart';
import 'message_list.dart';

class LogsWidget extends StatelessWidget {

  const LogsWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return MessageList(
      messages: InMemoryLogStore.logs,
    );
  }
}