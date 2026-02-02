import 'detected_item.dart';
import 'vocabulary.dart';
import 'brain_challenge.dart';
import 'quiz.dart';

class HistoryItem {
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
  final String? croppedImage;
  final int timestamp;
  final bool isDiscovered;
  final int? lastViewedAt;

  HistoryItem({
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
    required this.timestamp,
    required this.isDiscovered,
    this.lastViewedAt,
  });

  String get subject => subjects.isNotEmpty ? subjects.first : 'General';

  factory HistoryItem.fromDetectedItem(DetectedItem item, int timestamp,
      {bool isDiscovered = false, int? lastViewedAt}) {
    return HistoryItem(
      id: item.id,
      objectName: item.objectName,
      translation: item.translation,
      subjects: item.subjects, 
      fact: item.fact,
      vocabulary: item.vocabulary,
      dictionarySentencesEN: item.dictionarySentencesEN,
      dictionarySentencesBM: item.dictionarySentencesBM,
      brainChallenges: item.brainChallenges,
      boundingBox: item.boundingBox,
      quiz: item.quiz,
      croppedImage: item.croppedImage,
      timestamp: timestamp,
      isDiscovered: isDiscovered,
      lastViewedAt: lastViewedAt,
    );
  }

  // Update fields safely
  HistoryItem copyWith({
    String? id,
    String? objectName,
    String? translation,
    List<String>? subjects, 
    String? fact,
    List<Vocabulary>? vocabulary,
    List<String>? dictionarySentencesEN,
    List<String>? dictionarySentencesBM,
    List<BrainChallenge>? brainChallenges,
    List<double>? boundingBox,
    Quiz? quiz,
    String? croppedImage,
    int? timestamp,
    bool? isDiscovered,
    int? lastViewedAt,
  }) {
    return HistoryItem(
      id: id ?? this.id,
      objectName: objectName ?? this.objectName,
      translation: translation ?? this.translation,
      subjects: subjects ?? this.subjects, 
      fact: fact ?? this.fact,
      vocabulary: vocabulary ?? this.vocabulary,
      dictionarySentencesEN: dictionarySentencesEN ?? this.dictionarySentencesEN,
      dictionarySentencesBM: dictionarySentencesBM ?? this.dictionarySentencesBM,
      brainChallenges: brainChallenges ?? this.brainChallenges,
      boundingBox: boundingBox ?? this.boundingBox,
      quiz: quiz ?? this.quiz,
      croppedImage: croppedImage ?? this.croppedImage,
      timestamp: timestamp ?? this.timestamp,
      isDiscovered: isDiscovered ?? this.isDiscovered,
      lastViewedAt: lastViewedAt ?? this.lastViewedAt,
    );
  }

  // Convert back to DetectedItem
  DetectedItem toDetectedItem() {
    return DetectedItem(
      id: id,
      objectName: objectName,
      translation: translation,
      subjects: subjects, 
      fact: fact,
      vocabulary: vocabulary,
      dictionarySentencesEN: dictionarySentencesEN,
      dictionarySentencesBM: dictionarySentencesBM,
      brainChallenges: brainChallenges,
      boundingBox: boundingBox,
      quiz: quiz,
      croppedImage: croppedImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
      'timestamp': timestamp,
      'isDiscovered': isDiscovered,
      'lastViewedAt': lastViewedAt,
    };
  }

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    // Handle both old 'subject' and new 'subjects' format
    List<String> subjectsList;
    if (json['subjects'] != null && json['subjects'] is List) {
      subjectsList = List<String>.from(json['subjects']);
    } else if (json['subject'] != null) {
      subjectsList = [json['subject'] as String];
    } else {
      subjectsList = ['General'];
    }

    return HistoryItem(
      id: json['id'] ?? '',
      objectName: json['objectName'] ?? '',
      translation: json['translation'] ?? '',
      subjects: subjectsList, 
      fact: json['fact'] ?? '',
      vocabulary: (json['vocabulary'] as List?)
              ?.map((v) => Vocabulary.fromJson(v))
              .toList() ??
          [],
      dictionarySentencesEN: List<String>.from(json['dictionarySentencesEN'] ?? []),
      dictionarySentencesBM: List<String>.from(json['dictionarySentencesBM'] ?? []),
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
      timestamp: json['timestamp'] ?? 0,
      isDiscovered: json['isDiscovered'] ?? false,
      lastViewedAt: json['lastViewedAt'],
    );
  }
}

