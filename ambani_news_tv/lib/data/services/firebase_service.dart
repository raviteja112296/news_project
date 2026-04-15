import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/article_model.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get all published articles
  Stream<List<ArticleModel>> getArticles() {
  return _db
      .collection('articles')
      .where('status', isEqualTo: 'published')
      .orderBy('publishedAt', descending: true)
      .snapshots()
      .map((snap) {
        print('Articles count: ${snap.docs.length}'); 
        return snap.docs
            .map((doc) => ArticleModel.fromMap(doc.data(), doc.id))
            .toList();
      });
}

  // Get articles by category
  Stream<List<ArticleModel>> getArticlesByCategory(String category) {
    return _db
        .collection('articles')
        .where('status', isEqualTo: 'published')
        .where('category', isEqualTo: category)
        .orderBy('publishedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => ArticleModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Get breaking news
  Stream<List<ArticleModel>> getBreakingNews() {
    return _db
        .collection('articles')
        .where('isBreaking', isEqualTo: true)
        .orderBy('publishedAt', descending: true)
        .limit(5)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => ArticleModel.fromMap(doc.data(), doc.id))
            .toList());
  }
}