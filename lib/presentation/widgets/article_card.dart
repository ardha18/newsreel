import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- Import Provider

import '../../domain/entities/article.dart';
import '../providers/bookmark_provider.dart'; // <--- Import Bookmark Provider

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const ArticleCard({
    super.key,
    required this.article,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Ambil tema untuk pewarnaan otomatis (Dark/Light)
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    // --- LOGIKA BOOKMARK (BARU) ---
    // listen: true (default) agar ikon berubah realtime saat diklik
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);

    // Cek apakah artikel ini ada di database bookmark?
    final isBookmarked =
        article.id != null && bookmarkProvider.isSaved(article.id!);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16), // Jarak antar kartu
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorScheme.surface, // Putih di Light, Abu di Dark
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            // Bayangan tipis agar elegan (hanya di Light Mode)
            if (theme.brightness == Brightness.light)
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- BAGIAN KIRI: TEKS ---
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Author Info
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.transparent,
                        backgroundImage: AssetImage('assets/images/logo.png'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        // Tambah Expanded biar nama panjang gak error
                        child: Text(
                          article.author ?? 'Unknown',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface.withOpacity(0.6),
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // 2. Judul Berita
                  Text(
                    article.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 12),

                  // 3. Footer: Tanggal & Stats
                  Row(
                    children: [
                      // Tanggal
                      Text(
                        _formatDate(article.publishedAt),
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withOpacity(0.5),
                          fontSize: 10,
                        ),
                      ),
                      const Spacer(),

                      // Ikon Statistik (Dummy UI)
                      _buildIconStat(Icons.favorite_border, "1", colorScheme),
                      const SizedBox(width: 12),
                      _buildIconStat(
                          Icons.chat_bubble_outline, "0", colorScheme),
                      const SizedBox(width: 12),

                      // --- TOMBOL BOOKMARK YANG BERFUNGSI ---
                      GestureDetector(
                        onTap: () {
                          // Panggil fungsi simpan/hapus di Provider
                          bookmarkProvider.toggleBookmark(article);
                        },
                        child: Icon(
                          // Ganti icon: Kalau tersimpan pakai Bookmark Isi, kalau belum Bookmark Border
                          isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          size:
                              22, // Ukuran sedikit diperbesar agar mudah ditekan
                          // Ganti warna: Kuning Emas kalau tersimpan
                          color: isBookmarked
                              ? const Color(0xFFFFD700)
                              : colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // --- BAGIAN KANAN: GAMBAR ---
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 100,
                height: 100,
                child: article.imageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: article.imageUrl!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: colorScheme.onSurface.withOpacity(0.1),
                          child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2)),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: colorScheme.onSurface.withOpacity(0.1),
                          child: const Icon(Icons.broken_image, size: 30),
                        ),
                      )
                    : Container(
                        // Fallback jika tidak ada gambar
                        color: colorScheme.primary,
                        child: const Icon(Icons.article, color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget kecil untuk ikon stats
  Widget _buildIconStat(IconData icon, String count, ColorScheme color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color.onSurface.withOpacity(0.6)),
        const SizedBox(width: 4),
        Text(
          count,
          style: TextStyle(
            fontSize: 12,
            color: color.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  // Helper format tanggal sederhana
  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return "${date.day}/${date.month}/${date.year}";
  }
}
