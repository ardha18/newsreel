import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/api_constants.dart';
import '../../models/article_model.dart';

class NewsRemoteDataSource {
  final SupabaseClient supabase;

  NewsRemoteDataSource(this.supabase);

  // Fungsi untuk mengambil semua berita dari Supabase
  Future<List<ArticleModel>> getArticles() async {
    try {
      final response = await supabase
          .from(ApiConstants.articlesTable)
          .select()
          .order('created_at', ascending: false); // Urutkan dari yang terbaru

      // Konversi data mentah (List<dynamic>) menjadi List<ArticleModel>
      // Kita pakai map() agar efisien
      return (response as List)
          .map((data) => ArticleModel.fromJson(data))
          .toList();
    } catch (e) {
      // Jika error (misal internet mati), kita lempar pesan error
      throw Exception('Gagal mengambil berita: $e');
    }
  }

  // (Opsional) Fungsi Search Berita
  Future<List<ArticleModel>> searchArticles(String query) async {
    try {
      final response = await supabase
          .from(ApiConstants.articlesTable)
          .select()
          .ilike('title',
              '%$query%'); // 'ilike' = search tidak peduli huruf besar/kecil

      return (response as List)
          .map((data) => ArticleModel.fromJson(data))
          .toList();
    } catch (e) {
      throw Exception('Gagal mencari berita: $e');
    }
  }
}
