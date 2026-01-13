import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:news_app/domain/entities/article.dart';
import 'package:news_app/presentation/providers/bookmark_provider.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    // Ambil tema aplikasi (Dark/Light)
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    // Logic Bookmark
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);
    final isBookmarked =
        article.id != null && bookmarkProvider.isSaved(article.id!);

    // Hitung Estimasi Waktu Baca (Asumsi: 200 kata per menit)
    final wordCount = article.content.split(' ').length;
    final readTime = (wordCount / 200).ceil();

    return Scaffold(
      // AppBar Transparan hanya untuk tombol Back
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Transparan
        elevation: 0, // Tidak ada bayangan
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. KATEGORI (Chip Hitam/Abu)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark
                    ? Colors.grey[800] // Abu gelap di Dark Mode
                    : Colors.black87, // Hitam di Light Mode
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                article.category ?? 'Umum',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 2. ROW: AUTHOR INFO & BOOKMARK
            Row(
              children: [
                // Avatar Author
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage('assets/images/logo.png'),
                ),
                const SizedBox(width: 12),

                // Nama Author
                Expanded(
                  child: Text(
                    article.author ?? 'Unknown Author',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Tombol Bookmark
                GestureDetector(
                  onTap: () {
                    bookmarkProvider.toggleBookmark(article);
                  },
                  child: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 28,
                    color: isBookmarked
                        ? const Color(0xFFFFD700)
                        : colorScheme.onSurface,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 3. TANGGAL & WAKTU BACA
            Text(
              "${_formatDate(article.publishedAt)}  |  Waktu Baca: $readTime Menit",
              style: textTheme.bodySmall?.copyWith(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 20),

            // 4. JUDUL BESAR
            Text(
              article.title,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.3,
                color: colorScheme.onSurface, // Otomatis Putih/Hitam
              ),
            ),

            const SizedBox(height: 16),

            // 5. DESKRIPSI (Intro)
            if (article.description != null)
              Text(
                article.description!,
                style: textTheme.bodyLarge?.copyWith(
                  height: 1.5,
                  color: colorScheme.onSurface.withOpacity(0.8),
                ),
              ),

            const SizedBox(height: 24),

            // 6. GAMBAR UTAMA
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: article.imageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: article.imageUrl!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[300],
                          child:
                              const Center(child: CircularProgressIndicator()),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image),
                        ),
                      )
                    : Container(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 8),

            // 7. CAPTION GAMBAR
            Center(
              child: Text(
                "Ilustrasi: ${article.title}",
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 8. ISI KONTEN (Teks Panjang)
            Text(
              article.content, // Isi berita panjang
              style: textTheme.bodyMedium?.copyWith(
                height: 1.8, // Jarak antar baris agar enak dibaca
                fontSize: 16,
                color: colorScheme.onSurface.withOpacity(0.9),
              ),
              textAlign: TextAlign.justify, // Rata kanan kiri
            ),

            // Jarak bawah agar tidak mentok layar hp paling bawah
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    // Format manual: 22 Desember 2025
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    return "${date.day} ${months[date.month - 1]} ${date.year}";
  }
}
