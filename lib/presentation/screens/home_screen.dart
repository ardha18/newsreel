import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:news_app/domain/entities/article.dart';
import 'package:news_app/presentation/providers/news_provider.dart';
import 'package:news_app/presentation/providers/theme_provider.dart';
import 'package:news_app/presentation/widgets/article_card.dart';

// Import Halaman Detail (Tetap dibutuhkan untuk klik berita)
import 'package:news_app/presentation/screens/article_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Update Kategori sesuai request kamu
  final List<String> _categories = [
    'All',
    'Olahraga',
    'Seni',
    'Teknologi',
    'Ekonomi',
    'Otomotif',
    'Hiburan',
    'Politik',
    'Kesehatan',
    'Trevel/Wisata'
  ];

  // Variable _selectedIndex SUDAH DIHAPUS karena tidak dipakai lagi di sini.

  @override
  Widget build(BuildContext context) {
    // Ambil theme provider untuk toggle switch
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      // 1. APP BAR (Header)
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Newsreel',
          style: GoogleFonts.merriweather(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        actions: [
          // Tombol Ganti Tema
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme(!isDark);
            },
          ),
          const SizedBox(width: 16),
        ],
      ),

      // 2. BODY (Isi Utama)
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          // KONDISI 1: Loading
          if (provider.state == NewsState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          // KONDISI 2: Error
          if (provider.state == NewsState.error) {
            return Center(child: Text(provider.message));
          }

          // KONDISI 3: Sukses (Loaded)
          if (provider.state == NewsState.loaded) {
            final articles = provider.articles;

            if (articles.isEmpty) {
              return const Center(child: Text("Belum ada berita."));
            }

            // Pisahkan: Item pertama jadi Breaking News, sisanya List biasa
            final breakingNews = articles.first;
            final otherNews =
                articles.length > 1 ? articles.sublist(1) : <Article>[];

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // A. CATEGORY CHIPS (Horizontal Scroll)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_categories.length, (index) {
                        // Logic kategori aktif sementara kita matikan atau default ke 0
                        // karena di main screen nanti logicnya beda.
                        // Disini kita buat simpel dulu:
                        final isSelected = index == 0;

                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(_categories[index]),
                            selected: isSelected,
                            // showCheckmark: false mencegah ukuran berubah saat diklik
                            showCheckmark: false,
                            onSelected: (selected) {
                              // Nanti bisa ditambahkan logic filter disini
                            },
                            // Styling agar mirip desain
                            selectedColor: Colors.black,
                            backgroundColor:
                                isDark ? Colors.grey[800] : Colors.white,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : (isDark ? Colors.white : Colors.black),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                  color: Colors.grey.withOpacity(0.3)),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // B. BREAKING NEWS LABEL
                  const Text(
                    "Breaking News",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  // C. BREAKING NEWS CARD (Custom Widget Besar)
                  _buildBreakingNewsCard(breakingNews, context),

                  const SizedBox(height: 24),

                  // D. BERITA LAINNYA (List)
                  const Text(
                    "Berita Lainnya",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  // Loop sisa berita menggunakan ArticleCard
                  ...otherNews.map((article) => ArticleCard(
                        article: article,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticleDetailScreen(article: article),
                            ),
                          );
                        },
                      )),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),

      // BAGIAN BOTTOM NAVIGATION BAR SUDAH DIHAPUS DARI SINI
    );
  }

  // Widget Khusus Breaking News (Gambar Besar di Atas)
  Widget _buildBreakingNewsCard(Article article, BuildContext context) {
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
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).cardColor,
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
            // Gambar Besar
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: 16 / 9,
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

            // Padding Text
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul Besar
                  Text(
                    article.title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // Metadata
                  Text(
                    "${article.publishedAt?.day ?? '-'} Des 2025 • ${article.author ?? 'Admin'}",
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
