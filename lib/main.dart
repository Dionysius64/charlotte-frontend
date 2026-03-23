import 'package:flutter/material.dart';

import 'widgets/chat_widget.dart';
import 'widgets/settings_widget.dart';
import 'widgets/logs_widget.dart';

void main() {
  runApp(const ChatApp());
}

enum ScreenType { chat, settings, logs }

class ChatApp extends StatefulWidget {
  const ChatApp({super.key});

  @override
  State<ChatApp> createState() => _ChatAppState();
}

class _ChatAppState extends State<ChatApp> {

  ScreenType currentScreen = ScreenType.chat;

  void navigate(ScreenType screen) {
    setState(() {
      currentScreen = screen;
    });
  }

  Widget getCurrentWidget() {
    switch (currentScreen) {
      case ScreenType.settings:
        return const SettingsWidget();
      case ScreenType.logs:
        return const LogsWidget();
      default:
        return const ChatWidget(conversationTitle: "Conversation");
    }
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      theme: ThemeData.dark(),

      home: Scaffold(

        // ✅ FIX: use AppBar
        appBar: AppBar(
          title: const Text(""),

          leading: IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => navigate(ScreenType.chat),
          ),

          actions: [

            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == "settings") {
                  navigate(ScreenType.settings);
                } else if (value == "logs") {
                  navigate(ScreenType.logs);
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: "settings",
                  child: Text("Settings"),
                ),
                PopupMenuItem(
                  value: "logs",
                  child: Text("Logs"),
                ),
              ],
            ),

          ],
        ),

        body: getCurrentWidget(),
      ),
    );
  }
}