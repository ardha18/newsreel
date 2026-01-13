import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:news_app/domain/entities/article.dart';
import 'package:news_app/presentation/providers/bookmark_provider.dart';
import 'package:news_app/presentation/providers/theme_provider.dart';
import 'package:news_app/presentation/screens/article_detail_screen.dart';

class BookmarkScreen extends StatefulWidget {
  // 1. TAMBAHKAN PARAMETER INI
  final VoidCallback? onGoHome;

  const BookmarkScreen({super.key, this.onGoHome});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<BookmarkProvider>(context, listen: false).loadBookmarks());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Bookmark Artikel',
          style: GoogleFonts.merriweather(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        // Tidak butuh tombol back manual karena sudah di Tab
      ),
      body: Consumer<BookmarkProvider>(
        builder: (context, provider, child) {
          final articles = provider.bookmarkedArticles;

          // --- KONDISI 1: KOSONG (EMPTY STATE) ---
          if (articles.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Tidak ada daftar artikel yang disimpan",
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Simpan artikel dan daftar artikel tersebut akan muncul di sini.",
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // --- TOMBOL LIHAT ARTIKEL ---
                    TextButton(
                      onPressed: () {
                        // 2. PANGGIL FUNGSI PINDAH TAB
                        if (widget.onGoHome != null) {
                          widget.onGoHome!();
                        }
                      },
                      child: Text(
                        "Lihat Artikel",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          // Warna teks menyesuaikan tema
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          }

          // --- KONDISI 2: ADA ISI (GRID VIEW) ---
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return _buildGridCard(article, context);
            },
          );
        },
      ),
    );
  }

  Widget _buildGridCard(Article article, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleDetailScreen(article: article),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: SizedBox(
                  width: double.infinity,
                  child: article.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: article.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              Container(color: Colors.grey[300]),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        )
                      : Container(
                          color: Colors.grey, child: const Icon(Icons.image)),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
