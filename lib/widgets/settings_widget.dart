import 'package:flutter/material.dart';

class SettingsWidget extends StatelessWidget {
  const SettingsWidget({super.key});

  void showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("About"),
          content: const Text("This app is a random chat experiment."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Alright"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return ListView(
      children: [

        ListTile(
          title: const Text("About"),
          onTap: () => showAbout(context),
        ),

      ],
    );
  }
}