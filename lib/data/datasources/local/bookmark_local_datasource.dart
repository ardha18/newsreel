import 'package:hive/hive.dart';
import '../../models/article_model.dart';

class BookmarkLocalDataSource {
  final Box<ArticleModel> articleBox;

  BookmarkLocalDataSource(this.articleBox);

  // Ambil semua yang disimpan
  List<ArticleModel> getSavedArticles() {
    return articleBox.values.toList();
  }

  // Simpan artikel (Bookmark)
  Future<void> saveArticle(ArticleModel article) async {
    await articleBox.put(article.id, article);
  }

  // Hapus artikel (Un-bookmark)
  Future<void> removeArticle(int id) async {
    await articleBox.delete(id);
  }

  // Cek apakah artikel ini sudah disimpan? (Untuk icon love merah/putih)
  bool isSaved(int id) {
    return articleBox.containsKey(id);
  }
}
