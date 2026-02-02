import 'detected_item.dart';

class LearningContent {
  final DetectedItem mainItem;
  final List<DetectedItem> otherItems;
  final String sceneDescription;

  LearningContent({
    required this.mainItem,
    required this.otherItems,
    required this.sceneDescription,
  });

  factory LearningContent.fromJson(Map<String, dynamic> json) {
    return LearningContent(
      mainItem: DetectedItem.fromJson(json['mainItem'] ?? {}),
      otherItems: (json['otherItems'] as List?)
              ?.map((item) => DetectedItem.fromJson(item))
              .toList() ??
          [],
      sceneDescription: json['sceneDescription'] ?? '',
    );
  }
}