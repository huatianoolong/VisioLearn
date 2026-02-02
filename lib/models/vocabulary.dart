class Vocabulary {
  final String word;
  final String meaning;

  Vocabulary({required this.word, required this.meaning});

  Map<String, dynamic> toJson() => {
        'word': word,
        'meaning': meaning,
      };

  factory Vocabulary.fromJson(Map<String, dynamic> json) => Vocabulary(
        word: json['word'] ?? '',
        meaning: json['meaning'] ?? '',
      );
}
