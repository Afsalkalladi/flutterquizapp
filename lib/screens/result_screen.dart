import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Quiz Finished'),
      content: Text(
        'Score: $score/$totalQuestions',
        style: const TextStyle(
          fontSize: 20,
        ),
      ),
      actions: [
        TextButton(
          onPressed: onRestart,
          child: const Text('Restart'),
        ),
      ],
    );
  }
}