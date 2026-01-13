import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:news_app/presentation/providers/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil status tema (Dark/Light)
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    final theme = Theme.of(context);

    // Variabel warna dinamis
    final backgroundColor = theme.scaffoldBackgroundColor;
    final textColor = isDark ? Colors.white : Colors.black;

    // --- PERBAIKAN DI SINI (Tambahkan tanda !) ---
    // Menggunakan tanda seru (!) untuk memastikan warna tidak null
    final subtitleColor = isDark ? Colors.grey[400]! : Colors.grey[600]!;
    final dividerColor = isDark ? Colors.grey[800]! : Colors.grey[200]!;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // 1. HEADER PROFILE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Row(
                  children: [
                    // Avatar Inisial
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: Colors.blue, // Warna biru sesuai desain
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          "KG", // Inisial Nama
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Teks Nama
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Selamat Datang",
                          style: TextStyle(
                            fontSize: 14,
                            color: subtitleColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Kelompok Group 2",
                          style: GoogleFonts.merriweather(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Divider Tebal (Pemisah)
              Divider(thickness: 8, color: dividerColor),

              // 2. MENU LIST
              _buildMenuItem(context, "Pusat bantuan", textColor),
              _buildDivider(dividerColor),

              _buildMenuItem(context, "Ketentuan penggunaan", textColor),
              _buildDivider(dividerColor),

              _buildMenuItem(context, "Kebijakan privasi", textColor),
              _buildDivider(dividerColor),

              _buildMenuItem(context, "Hapus akun", textColor),

              // Divider Tebal (Pemisah Footer)
              Divider(thickness: 8, color: dividerColor),

              // 3. FOOTER (Sign Out & Version)
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tombol Sign Out
                    InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text("Fitur Logout belum diimplementasikan")),
                        );
                      },
                      child: const Text(
                        "Sign out",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Versi Aplikasi
                    Text(
                      "Version 1.5",
                      style: TextStyle(
                        fontSize: 14,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper untuk membuat Item Menu
  Widget _buildMenuItem(BuildContext context, String title, Color textColor) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: textColor.withOpacity(0.5),
      ),
      onTap: () {
        // Navigasi kosong
      },
    );
  }

  // Widget Helper untuk Garis Tipis antar menu
  Widget _buildDivider(Color color) {
    return Divider(
      height: 1,
      thickness: 1,
      color: color,
      indent: 24,
      endIndent: 24,
    );
  }
}
