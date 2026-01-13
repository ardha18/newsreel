import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/presentation/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer: Tunggu 3 detik, lalu pindah ke MainScreen
    Future.delayed(const Duration(seconds: 3), () {
      // Cek mounted agar tidak error jika user keluar aplikasi sebelum 3 detik
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Mengambil tema (Dark/Light)
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        // ANIMASI: TweenAnimationBuilder
        // Kita menganimasikan nilai 'double' dari 0.0 (kecil/transparan) ke 1.0 (besar/jelas)
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration:
              const Duration(milliseconds: 1500), // Animasi berjalan 1.5 detik
          curve: Curves.easeOutExpo, // Efek gerak lambat di akhir (elegan)
          builder: (context, value, child) {
            return Opacity(
              opacity: value, // Transparansi (0 -> 1)
              child: Transform.scale(
                scale: 0.8 + (value * 0.2), // Zoom (0.8 -> 1.0)
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // LOGO TEKS
                    Text(
                      "Newsreel",
                      style: GoogleFonts.merriweather(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // TAGLINE KECIL (Opsional)
                    Text(
                      "Berita Terkini & Terpercaya",
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
