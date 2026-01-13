import 'package:flutter/material.dart';
import 'package:news_app/domain/entities/article.dart';
import 'package:news_app/data/repositories/article_repository_impl.dart';

enum NewsState { initial, loading, loaded, error }

class NewsProvider extends ChangeNotifier {
  final ArticleRepositoryImpl repository;

  NewsProvider({required this.repository});

  NewsState _state = NewsState.initial;
  List<Article> _articles = [];
  String _message = '';

  // Getter agar UI bisa baca data (tapi gak bisa ubah langsung)
  NewsState get state => _state;
  List<Article> get articles => _articles;
  String get message => _message;

  // Fungsi: Ambil Berita
  Future<void> fetchArticles() async {
    _state = NewsState.loading;
    notifyListeners(); // Kabari UI: "Woy, munculin loading spinner!"

    try {
      final result = await repository.getArticles();
      _articles = result;
      _state = NewsState.loaded;
      notifyListeners(); // Kabari UI: "Data siap, tampilkan list!"
    } catch (e) {
      _state = NewsState.error;
      _message = "Gagal memuat berita: $e";
      notifyListeners(); // Kabari UI: "Error nih, tampilkan pesan!"
    }
  }
}
