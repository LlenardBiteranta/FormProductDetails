import 'package:flutter/material.dart';

class ResultDialog extends StatelessWidget {
  final String title;
  final Map<String, dynamic> data;

  const ResultDialog({
    super.key,
    required this.title,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries
            .map((e) => Text('${e.key}: ${e.value}'))
            .toList(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
