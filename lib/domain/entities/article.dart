// Entity adalah objek murni yang akan dipakai oleh UI
class Article {
  final int? id;
  final String title;
  final String? description;
  final String content;
  final String? imageUrl;
  final String? author;
  final String? category;
  final DateTime? publishedAt;

  const Article({
    this.id,
    required this.title,
    this.description,
    required this.content,
    this.imageUrl,
    this.author,
    this.category,
    this.publishedAt,
  });
}
