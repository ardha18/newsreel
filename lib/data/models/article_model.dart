import 'package:hive/hive.dart';
import 'package:news_app/domain/entities/article.dart';

part 'article_model.g.dart';

@HiveType(typeId: 0)
class ArticleModel extends Article {
  @HiveField(0)
  @override
  final int? id;

  @HiveField(1)
  @override
  final String title;

  @HiveField(2)
  @override
  final String? description;

  @HiveField(3)
  @override
  final String content;

  @HiveField(4)
  @override
  final String? imageUrl;

  @HiveField(5)
  @override
  final String? author;

  @HiveField(6)
  @override
  final String? category;

  @HiveField(7)
  @override
  final DateTime? publishedAt;

  const ArticleModel({
    this.id,
    required this.title,
    this.description,
    required this.content,
    this.imageUrl,
    this.author,
    this.category,
    this.publishedAt,
  }) : super(
          id: id,
          title: title,
          description: description,
          content: content,
          imageUrl: imageUrl,
          author: author,
          category: category,
          publishedAt: publishedAt,
        );

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] as int?,
      title: json['title'] ?? 'No Title',
      description: json['description'],
      content: json['content'] ?? '',
      imageUrl: json['image_url'],
      author: json['author'],
      category: json['category'],
      publishedAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'content': content,
      'image_url': imageUrl,
      'author': author,
      'category': category,
      'created_at': publishedAt?.toIso8601String(),
    };
  }
}
