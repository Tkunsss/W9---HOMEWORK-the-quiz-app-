import '../model/question.dart';
import '../model/quiz.dart';
import '../model/playeranswer.dart';

class QuizService {
  late Quiz quiz;
  final List<PlayerAnswer> answer = [];
  int get score {
    return answer.where((answer) {
      final question = quiz.questions.firstWhere(
        (question) => question.id == answer.questionId,
      );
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

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
