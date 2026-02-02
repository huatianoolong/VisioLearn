class Quiz {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  Quiz({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  Map<String, dynamic> toJson() => {
        'question': question,
        'options': options,
        'correctIndex': correctIndex,
        'explanation': explanation,
      };

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        question: json['question'] ?? '',
        options: List<String>.from(json['options'] ?? []),
        correctIndex: json['correctIndex'] ?? 0,
        explanation: json['explanation'] ?? '',
      );
}
