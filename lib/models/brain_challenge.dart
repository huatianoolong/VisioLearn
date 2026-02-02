class BrainChallenge {
  final String question;
  final String answer;

  BrainChallenge({required this.question, required this.answer});

  Map<String, dynamic> toJson() => {
        'question': question,
        'answer': answer,
      };

  factory BrainChallenge.fromJson(Map<String, dynamic> json) => BrainChallenge(
        question: json['question'] ?? '',
        answer: json['answer'] ?? '',
      );
}
