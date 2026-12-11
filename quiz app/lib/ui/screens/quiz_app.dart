import 'package:flutter/material.dart';

import '../screens/questions/question_screen.dart';
import '../../ui/screens/result/result_screen.dart';
import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _Quizstate();
}
// Welcome → Question 1 → Question 2 → Result → Welcome

class _Quizstate extends State<QuizApp> {
  final List<String> screenlist = ['welcome','question','result',]; // make list for call back
  late String currentscreen = screenlist[0];
  int currentscreenindex = 0;
  int currentquestionindex = 0;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentscreen = screenlist[1];
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    final question = widget.quizService.quiz.questions[currentquestionindex]; // get question
    widget.quizService.setPlayerAnswer(question.id, answer); // save player
    setState(() {
      if (currentquestionindex < widget.quizService.quiz.questions.length - 1) {
        currentquestionindex++;
        // Checks if there are more questions available.
      } else {
        currentscreen = screenlist[2];
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    widget.quizService.resetAnswers();
    setState(() {
      currentscreen = screenlist[0];
    });
  }

  Widget buildCurrentScreen() {
    // widget for each screen defult welcome
    final questions = widget.quizService.quiz.questions;
    switch (currentscreen) {
      case 'question':
        return QuestionScreen(
          question: questions[currentquestionindex],
          onAnswerSelected: onAnswerSelected,
        );
      case 'result':
        return ResultScreen(
          score: widget.quizService.score,
          totalQuestions: widget.quizService.totalQuestions,
          onReStartPressed: onReStartPressed,
        );
      default:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(child: buildCurrentScreen()),
      ),
    );
  }
}
