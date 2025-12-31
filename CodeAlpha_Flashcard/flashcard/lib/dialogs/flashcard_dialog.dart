import 'package:flutter/material.dart';

class FlashcardDialog extends StatelessWidget {
  final TextEditingController questionController;
  final TextEditingController answerController;
  final VoidCallback onSave;
  final String title;

  const FlashcardDialog({
    super.key,
    required this.questionController,
    required this.answerController,
    required this.onSave,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: questionController,
            decoration: const InputDecoration(labelText: "Question"),
          ),
          TextField(
            controller: answerController,
            decoration: const InputDecoration(labelText: "Answer"),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            onSave();
            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
