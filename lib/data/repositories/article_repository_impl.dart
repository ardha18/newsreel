import 'package:news_app/domain/entities/article.dart';
import 'package:news_app/domain/repositories/article_repository.dart';
import 'package:news_app/data/datasources/local/bookmark_local_datasource.dart';
import 'package:news_app/data/datasources/remote/news_remote_datasource.dart';
import 'package:news_app/data/models/article_model.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final NewsRemoteDataSource remoteDataSource;
  final BookmarkLocalDataSource localDataSource;

  ArticleRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Article>> getArticles() async {
    final articleModels = await remoteDataSource.getArticles();
    return articleModels;
  }

  @override
  List<Article> getSavedArticles() {
    return localDataSource.getSavedArticles();
  }

  @override
  Future<void> saveArticle(Article article) async {
    // Konversi dari Entity (Domain) ke Model (Data)
    final model = ArticleModel(
      id: article.id,
      title: article.title,
      description: article.description,
      content: article.content,
      imageUrl: article.imageUrl,
      author: article.author,
      category: article.category,
      publishedAt: article.publishedAt,
    );

    await localDataSource.saveArticle(model);
  }

  @override
  Future<void> removeArticle(int id) async {
    await localDataSource.removeArticle(id);
  }

  @override
  bool isSaved(int id) {
    return localDataSource.isSaved(id);
  }
}
