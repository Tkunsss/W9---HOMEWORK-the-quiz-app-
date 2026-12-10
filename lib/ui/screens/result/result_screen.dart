import 'package:flutter/material.dart';

import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final VoidCallback onReStartPressed;
  const ResultScreen({super.key, required this.onReStartPressed, required this.score, required this.totalQuestions});

  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'You got $score on $totalQuestions question',
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
