import 'package:flutter/material.dart';
import '../../data/models/article_model.dart';
import '../../data/services/firebase_service.dart';

class HomeProvider extends ChangeNotifier {
  final FirebaseService _service = FirebaseService();

  List<ArticleModel> _articles = [];
  List<ArticleModel> _breaking = [];
  bool _isLoading = false;
  String _selectedCategory = 'ಎಲ್ಲಾ ಸುದ್ದಿ';

  // Getters
  List<ArticleModel> get articles => _articles;
  List<ArticleModel> get breaking => _breaking;
  bool get isLoading => _isLoading;
  String get selectedCategory => _selectedCategory;

  List<ArticleModel> get filteredArticles {
    debugPrint("📂 Filtering category: $_selectedCategory");

    if (_selectedCategory == 'ಎಲ್ಲಾ ಸುದ್ದಿ') return _articles;

    return _articles
        .where((a) => a.category == _selectedCategory)
        .toList();
  }

  void init() {
    debugPrint("🚀 HomeProvider init started");

    _setLoading(true);

    // 🔥 Articles Listener
    _service.getArticles().listen((data) {
      debugPrint("📡 Articles received: ${data.length}");

      for (var a in data) {
        debugPrint("📰 Article: ${a.title}");
      }

      _articles = data;
      _setLoading(false);
    }, onError: (e) {
      debugPrint("❌ Error fetching articles: $e");
      _setLoading(false);
    });

    // 🔥 Breaking News Listener
    _service.getBreakingNews().listen((data) {
      debugPrint("🚨 Breaking news count: ${data.length}");

      _breaking = data;
      notifyListeners();
    }, onError: (e) {
      debugPrint("❌ Error fetching breaking news: $e");
    });
  }

  void setCategory(String category) {
    debugPrint("📌 Category changed to: $category");

    _selectedCategory = category;
    notifyListeners();
  }

  void _setLoading(bool value) {
    debugPrint("⏳ Loading: $value");

    _isLoading = value;
    notifyListeners();
  }
}