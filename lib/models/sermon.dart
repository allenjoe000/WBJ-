class Sermon {
  final String id;
  final String title;
  final String description;
  final String youtubeUrl;
  final String speaker;
  final DateTime date;
  final String imageUrl;

  Sermon({
    required this.id,
    required this.title,
    required this.description,
    required this.youtubeUrl,
    required this.speaker,
    required this.date,
    required this.imageUrl,
  });

  factory Sermon.fromJson(Map<String, dynamic> json) {
    return Sermon(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      youtubeUrl: json['youtubeUrl'] ?? '',
      speaker: json['speaker'] ?? '',
      date: json['date'] != null
          ? DateTime.parse(json['date'])
          : DateTime.now(),
      imageUrl: json['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'youtubeUrl': youtubeUrl,
      'speaker': speaker,
      'date': date.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }
}
