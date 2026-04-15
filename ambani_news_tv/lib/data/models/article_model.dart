class ArticleModel {
  final String id;
  final String title;
  final String body;
  final String imageUrl;
  final String category;
  final String author;
  final String language;
  final DateTime publishedAt;
  final bool isBreaking;
  final String? videoUrl; // ← added

  ArticleModel({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.category,
    required this.author,
    required this.language,
    required this.publishedAt,
    this.isBreaking = false,
    this.videoUrl,
  });

  // From Firestore
  factory ArticleModel.fromMap(Map<String, dynamic> map, String id) {
    return ArticleModel(
      id: id,
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      category: map['category'] ?? '',
      author: map['author'] ?? '',
      language: map['language'] ?? 'Kannada',
      publishedAt: (map['publishedAt'] as dynamic).toDate(),
      isBreaking: map['isBreaking'] ?? false,
      videoUrl: map['videoUrl'],     // ← added
    );
  }

  // To Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'body': body,
      'imageUrl': imageUrl,
      'category': category,
      'author': author,
      'language': language,
      'publishedAt': publishedAt,
      'isBreaking': isBreaking,
      'videoUrl': videoUrl,          // ← added
    };
  }
}