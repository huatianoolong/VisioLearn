import 'vocabulary.dart';
import 'brain_challenge.dart';
import 'quiz.dart';
import 'dart:typed_data';

class DetectedItem {
  final String id;
  final String objectName;
  final String translation;
  final List<String> subjects; 
  final String fact;
  final List<Vocabulary> vocabulary;
  final List<String> dictionarySentencesEN;
  final List<String> dictionarySentencesBM;
  final List<BrainChallenge> brainChallenges;
  final List<double> boundingBox;
  final Quiz quiz;
  String? croppedImage;
  final Uint8List? croppedImageBytes;

  DetectedItem({
    required this.id,
    required this.objectName,
    required this.translation,
    required this.subjects, 
    required this.fact,
    required this.vocabulary,
    required this.dictionarySentencesEN,
    required this.dictionarySentencesBM,
    required this.brainChallenges,
    required this.boundingBox,
    required this.quiz,
    this.croppedImage,
    this.croppedImageBytes,
  });

  String get subject => subjects.isNotEmpty ? subjects.first : 'General';

  Map<String, dynamic> toJson() => {
    'id': id,
    'objectName': objectName,
    'translation': translation,
    'subjects': subjects, 
    'fact': fact,
    'vocabulary': vocabulary.map((v) => v.toJson()).toList(),
    'dictionarySentencesEN': dictionarySentencesEN,
    'dictionarySentencesBM': dictionarySentencesBM,
    'brainChallenges': brainChallenges.map((b) => b.toJson()).toList(),
    'boundingBox': boundingBox,
    'quiz': quiz.toJson(),
    'croppedImage': croppedImage,
  };

  factory DetectedItem.fromJson(Map<String, dynamic> json) {
    List<String> subjectsList;
    if (json['subjects'] != null && json['subjects'] is List) {
      subjectsList = List<String>.from(json['subjects']);
    } else if (json['subject'] != null && json['subject'] is String) {
      subjectsList = [json['subject'] as String];
    } else {
      subjectsList = ['General'];
    }

    return DetectedItem(
      id: json['id'] ?? '',
      objectName: json['objectName'] ?? '',
      translation: json['translation'] ?? '',
      subjects: subjectsList,
      fact: json['fact'] ?? '',
      vocabulary: (json['vocabulary'] as List?)
          ?.map((v) => Vocabulary.fromJson(v))
          .toList() ??
          [],
      dictionarySentencesEN:
          List<String>.from(json['dictionarySentencesEN'] ?? []),
      dictionarySentencesBM:
          List<String>.from(json['dictionarySentencesBM'] ?? []),
      brainChallenges: (json['brainChallenges'] as List?)
          ?.map((b) => BrainChallenge.fromJson(b))
          .toList() ??
          [],
      boundingBox: (json['boundingBox'] as List?)
          ?.map((e) => (e as num).toDouble())
          .toList() ??
          [0.0, 0.0, 0.0, 0.0],
      quiz: Quiz.fromJson(json['quiz'] ?? {}),
      croppedImage: json['croppedImage'],
    );
  }
}
