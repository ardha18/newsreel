import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// --- IMPORT FILE-FILE ---
import 'package:news_app/core/constants/api_constants.dart';
import 'package:news_app/core/theme/app_theme.dart';
import 'package:news_app/data/models/article_model.dart';

// Import Provider
import 'package:news_app/presentation/providers/theme_provider.dart';
import 'package:news_app/presentation/providers/news_provider.dart';
import 'package:news_app/presentation/providers/bookmark_provider.dart';

// Import Logic Data (Repository & Datasource)
import 'package:news_app/data/repositories/article_repository_impl.dart';
import 'package:news_app/data/datasources/remote/news_remote_datasource.dart';
import 'package:news_app/data/datasources/local/bookmark_local_datasource.dart';

// --- UPDATE TERAKHIR: SPLASH SCREEN ---
import 'package:news_app/presentation/screens/splash_screen.dart'; // (Sebagai pintu masuk)

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Init Supabase (Koneksi Internet)
  await Supabase.initialize(
    url: ApiConstants.supabaseUrl,
    anonKey: ApiConstants.supabaseAnonKey,
  );

  // 2. Init Hive (Database Lokal)
  await Hive.initFlutter();

  // Daftarkan Adapter (Agar Hive mengerti cara simpan ArticleModel)
  Hive.registerAdapter(ArticleModelAdapter());

  // Buka kotak penyimpanan bookmark
  await Hive.openBox<ArticleModel>('bookmarks');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- DEPENDENCY INJECTION (MENYIAPKAN BAHAN-BAHAN) ---

    // A. Siapkan Supabase Client
    final supabaseClient = Supabase.instance.client;

    // B. Siapkan Datasource (Remote & Local)
    final remoteDataSource = NewsRemoteDataSource(supabaseClient);
    final localDataSource =
        BookmarkLocalDataSource(Hive.box<ArticleModel>('bookmarks'));

    // C. Siapkan Repository (Gabungan Remote & Local)
    final articleRepository = ArticleRepositoryImpl(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
    );

    // --- SETUP PROVIDER ---
    return MultiProvider(
      providers: [
        // 1. Provider Tema (Dark/Light Mode)
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),

        // 2. Provider Berita (Logic ambil data dari internet)
        ChangeNotifierProvider(
          create: (_) =>
              NewsProvider(repository: articleRepository)..fetchArticles(),
          // '..fetchArticles()' artinya: Begitu aplikasi dibuka, langsung tarik data berita!
        ),

        // 3. Provider Bookmark (Logic simpan data ke HP)
        ChangeNotifierProvider(
          create: (_) =>
              BookmarkProvider(repository: articleRepository)..loadBookmarks(),
          // '..loadBookmarks()' artinya: Begitu aplikasi dibuka, cek apakah ada berita tersimpan?
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Newsreel',
            debugShowCheckedModeBanner: false,

            // Konfigurasi Tema
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,

            // --- PINTU MASUK APLIKASI ---
            // Sekarang mulai dari Splash Screen dulu!
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
