class Question {
  final String title;
  final String id;
  final List<String> possibleAnswers;
  final String goodAnswer;

  const Question({
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswer,
    required this.id,
  });
}
