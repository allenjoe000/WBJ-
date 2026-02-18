class PrayerRequest {
  final String id;
  final String title;
  final String description;
  final String submittedBy;
  final DateTime? submittedDate;
  final List<String> prayerUsers;
  final bool isPublic;
  final String status;

  PrayerRequest({
    required this.id,
    required this.title,
    required this.description,
    required this.submittedBy,
    this.submittedDate,
    this.prayerUsers = const [],
    this.isPublic = true,
    this.status = 'active',
  });

  factory PrayerRequest.fromJson(Map<String, dynamic> json) {
    return PrayerRequest(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      submittedBy: json['submittedBy'] ?? '',
      submittedDate: json['submittedDate'] != null
          ? DateTime.parse(json['submittedDate'])
          : null,
      prayerUsers: List<String>.from(json['prayerUsers'] ?? []),
      isPublic: json['isPublic'] ?? true,
      status: json['status'] ?? 'active',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'submittedBy': submittedBy,
      'submittedDate': submittedDate?.toIso8601String(),
      'prayerUsers': prayerUsers,
      'isPublic': isPublic,
      'status': status,
    };
  }
}
