class Scripture {
  final String id;
  final String book;
  final int chapter;
  final int verse;
  final String text;
  final String version;
  final DateTime? dateAdded;

  Scripture({
    required this.id,
    required this.book,
    required this.chapter,
    required this.verse,
    required this.text,
    required this.version,
    this.dateAdded,
  });

  factory Scripture.fromJson(Map<String, dynamic> json) {
    return Scripture(
      id: json['id'] ?? '',
      book: json['book'] ?? '',
      chapter: json['chapter'] ?? 0,
      verse: json['verse'] ?? 0,
      text: json['text'] ?? '',
      version: json['version'] ?? 'KJV',
      dateAdded: json['dateAdded'] != null
          ? DateTime.parse(json['dateAdded'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'book': book,
      'chapter': chapter,
      'verse': verse,
      'text': text,
      'version': version,
      'dateAdded': dateAdded?.toIso8601String(),
    };
  }

  String get reference => '$book $chapter:$verse';
}
