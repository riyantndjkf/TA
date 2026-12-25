import 'dart:convert';

class HistoryItem {
  final String id;
  final String label;
  final double confidence;
  final String imagePath;
  final DateTime createdAt;
  final int inferenceMs;

  const HistoryItem({
    required this.id,
    required this.label,
    required this.confidence,
    required this.imagePath,
    required this.createdAt,
    required this.inferenceMs,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'label': label,
        'confidence': confidence,
        'imagePath': imagePath,
        'createdAt': createdAt.toIso8601String(),
        'inferenceMs': inferenceMs,
      };

  String toJson() => jsonEncode(toMap());

  factory HistoryItem.fromJson(String source) {
    final map = jsonDecode(source) as Map<String, dynamic>;
    return HistoryItem(
      id: map['id'] as String,
      label: map['label'] as String,
      confidence: (map['confidence'] as num).toDouble(),
      imagePath: map['imagePath'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      inferenceMs: (map['inferenceMs'] as num?)?.toInt() ?? 0,
    );
  }
}
