class Worship {
  final String id;
  final String title;
  final String description;
  final String youtubeUrl;
  final String artist;
  final DateTime date;
  final String imageUrl;

  Worship({
    required this.id,
    required this.title,
    required this.description,
    required this.youtubeUrl,
    required this.artist,
    required this.date,
    required this.imageUrl,
  });

  factory Worship.fromJson(Map<String, dynamic> json) {
    return Worship(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      youtubeUrl: json['youtubeUrl'] ?? '',
      artist: json['artist'] ?? '',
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
      'artist': artist,
      'date': date.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }
}
