import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- 1. Import Provider
import 'package:news_app/presentation/providers/theme_provider.dart'; // <--- 2. Import ThemeProvider

import 'package:news_app/presentation/screens/home_screen.dart';
import 'package:news_app/presentation/screens/bookmark_screen.dart';
import 'package:news_app/presentation/screens/notification_screen.dart';
import 'package:news_app/presentation/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomeScreen(),
      BookmarkScreen(
        onGoHome: () {
          setState(() {
            _currentIndex = 0;
          });
        },
      ),
      const NotificationScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // 3. Cek apakah sedang Dark Mode?
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,

        // --- 4. PERBAIKAN WARNA (DINAMIS) ---
        // Jika Dark Mode -> Putih, Jika Light Mode -> Hitam
        selectedItemColor: isDark ? Colors.white : Colors.black,

        // Warna icon mati: Abu terang di dark mode, abu biasa di light mode
        unselectedItemColor: isDark ? Colors.grey[400] : Colors.grey,

        // Pastikan background bar mengikuti tema (Hitam/Putih)
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), // Stroke
            activeIcon: Icon(Icons.home_filled), // Fill
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            activeIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            activeIcon: Icon(Icons.notifications),
            label: 'Notif',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
