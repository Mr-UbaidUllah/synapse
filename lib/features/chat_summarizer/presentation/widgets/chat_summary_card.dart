import 'package:flutter/material.dart';

class ChatSummaryCard extends StatelessWidget {
  final String summary;

  const ChatSummaryCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(summary),
      ),
    );
  }
}
