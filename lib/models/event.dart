class Event {
  final String id;
  final String title;
  final String description;
  final DateTime eventDate;
  final String location;
  final String imageUrl;
  final String? registrationLink;
  final int capacity;
  final int registered;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
    required this.location,
    required this.imageUrl,
    this.registrationLink,
    this.capacity = 0,
    this.registered = 0,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      eventDate: json['eventDate'] != null
          ? DateTime.parse(json['eventDate'])
          : DateTime.now(),
      location: json['location'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      registrationLink: json['registrationLink'],
      capacity: json['capacity'] ?? 0,
      registered: json['registered'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'eventDate': eventDate.toIso8601String(),
      'location': location,
      'imageUrl': imageUrl,
      'registrationLink': registrationLink,
      'capacity': capacity,
      'registered': registered,
    };
  }

  bool get isUpcoming => eventDate.isAfter(DateTime.now());
}
