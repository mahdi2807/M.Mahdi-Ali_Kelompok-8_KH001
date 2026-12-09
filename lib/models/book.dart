class Book {
  final int id;
  final String title;
  final String author;
  final bool isRead;
  final double latitude;
  final double longitude;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.isRead = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  Book copyWith({
    int? id,
    String? title,
    String? author,
    bool? isRead,
    double? latitude,
    double? longitude,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      isRead: isRead ?? this.isRead,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    final userId = json['userId'] ?? 1;
    return Book(
      id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
      title: (json['title'] ?? '').toString(),
      author: (json['author'] ?? 'Penulis Demo $userId').toString(),
      isRead: json['isRead'] is bool ? json['isRead'] : false,
      latitude: (json['latitude'] is num) ? (json['latitude'] as num).toDouble() : 0.0,
      longitude: (json['longitude'] is num) ? (json['longitude'] as num).toDouble() : 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'isRead': isRead,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };
  }
}