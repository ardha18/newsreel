import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:news_app/presentation/providers/theme_provider.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // --- DATA DUMMY ---
  // Ubah list ini menjadi kosong [] untuk melihat tampilan "Empty State"
  List<Map<String, dynamic>> notifications = [
    {
      'title': 'Berita Hangat: AI Menguasai Dunia',
      'body':
          'Artikel terbaru tentang perkembangan AI di Indonesia baru saja terbit.',
      'time': '2 jam yang lalu',
      'isRead': false,
    },
    {
      'title': 'Diskon Buku Vefa!',
      'body':
          'Dapatkan diskon 50% untuk pembelian buku pemrograman minggu ini.',
      'time': '1 hari yang lalu',
      'isRead': true,
    },
    {
      'title': 'Selamat Datang di Newsreel',
      'body': 'Terima kasih telah mengunduh aplikasi kami. Selamat membaca!',
      'time': '3 hari yang lalu',
      'isRead': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // 1. HAPUS variabel 'theme' yang tidak terpakai
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Notifikasi',
          style: GoogleFonts.merriweather(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        actions: [
          if (notifications.isNotEmpty) ...[
            // Tombol Tandai Semua Terbaca
            IconButton(
              tooltip: "Tandai semua terbaca",
              icon: Icon(Icons.done_all,
                  color: isDark ? Colors.white : Colors.black),
              onPressed: () {
                setState(() {
                  for (var n in notifications) {
                    n['isRead'] = true;
                  }
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  // 2. TAMBAHKAN 'const' di sini
                  const SnackBar(
                      content: Text("Semua notifikasi ditandai terbaca")),
                );
              },
            ),
            // Tombol Hapus Semua
            IconButton(
              tooltip: "Hapus semua",
              icon: Icon(Icons.delete_outline,
                  color: isDark ? Colors.red[300] : Colors.red),
              onPressed: () {
                setState(() {
                  notifications.clear();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  // 2. TAMBAHKAN 'const' di sini
                  const SnackBar(content: Text("Semua notifikasi dihapus")),
                );
              },
            ),
            // 2. TAMBAHKAN 'const' di sini
            const SizedBox(width: 8),
          ]
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyState(isDark)
          : _buildNotificationList(isDark),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Saat ini tidak ada notifikasi untuk Anda.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationList(bool isDark) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      // 2. TAMBAHKAN 'const' di sini
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = notifications[index];
        final bool isRead = item['isRead'];

        return Dismissible(
          key: UniqueKey(),
          background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20), // Tambah const
              child:
                  const Icon(Icons.delete, color: Colors.white) // Tambah const
              ),
          onDismissed: (direction) {
            setState(() {
              notifications.removeAt(index);
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: !isRead
                  ? (isDark ? Colors.blue.withOpacity(0.1) : Colors.blue[50])
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                child: Icon(
                  Icons.notifications,
                  color: isDark ? Colors.white : Colors.black,
                  size: 20,
                ),
              ),
              title: Text(
                item['title'],
                style: TextStyle(
                  fontWeight: !isRead ? FontWeight.bold : FontWeight.normal,
                  fontSize: 14,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    item['body'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: isDark ? Colors.grey[400] : Colors.grey[700],
                        fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['time'],
                    style: const TextStyle(
                        fontSize: 10, color: Colors.grey), // Tambah const
                  ),
                ],
              ),
              trailing: !isRead
                  ? Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
              onTap: () {
                setState(() {
                  notifications[index]['isRead'] = true;
                });
              },
            ),
          ),
        );
      },
    );
  }
}
