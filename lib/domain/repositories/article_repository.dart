// Gunakan package:news_app agar jalur pastinya jelas
import 'package:news_app/domain/entities/article.dart';

abstract class ArticleRepository {
  // Ambil berita dari Internet
  Future<List<Article>> getArticles();

  // Fitur Bookmark (Lokal)
  List<Article> getSavedArticles();
  Future<void> saveArticle(Article article);
  Future<void> removeArticle(int id);
  bool isSaved(int id);
}
