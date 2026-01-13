import 'package:flutter/material.dart';
import 'package:news_app/domain/entities/article.dart';
import 'package:news_app/domain/repositories/article_repository.dart';

class BookmarkProvider extends ChangeNotifier {
  final ArticleRepository repository;

  BookmarkProvider({required this.repository});

  // Data list bookmark yang sedang tampil
  List<Article> _bookmarkedArticles = [];
  List<Article> get bookmarkedArticles => _bookmarkedArticles;

  // Load awal saat aplikasi dibuka
  void loadBookmarks() {
    _bookmarkedArticles = repository.getSavedArticles();
    notifyListeners();
  }

  // Cek apakah artikel ini ada di bookmark? (Untuk warna icon kuning/abu)
  bool isSaved(int id) {
    return repository.isSaved(id);
  }

  // Fungsi Tombol Ditekan
  Future<void> toggleBookmark(Article article) async {
    if (article.id == null) return;

    if (isSaved(article.id!)) {
      await repository.removeArticle(article.id!); // Hapus kalau sudah ada
    } else {
      await repository.saveArticle(article); // Simpan kalau belum ada
    }

    loadBookmarks(); // Refresh data
  }
}
