import '../model/question.dart';
import '../model/quiz.dart';
import '../model/playeranswer.dart';

class QuizService {
  late Quiz quiz; // Use late because the quiz will be assigned a value later.
  final List<PlayerAnswer> answer = [];
  int get score {
    // Calculates the player's score by counting correct answers.
    return answer.where((answer) { 
      final question = quiz.questions.firstWhere((question) => question.id == answer.questionId,);
      return answer.selectedAnswer == question.goodAnswer;
    }).length;
  }

  int get totalQuestions => quiz.questions.length;

  void setPlayerAnswer(String questionId, String selectedAnswer) {
    answer.add(
      PlayerAnswer(questionId: questionId, selectedAnswer: selectedAnswer),
    );
  }

  void resetAnswers() {
    answer.clear();
  }

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: 'q1',
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: 'q2',
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );
    Question q3 = const Question(
      id: 'q3',
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2,q3];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
