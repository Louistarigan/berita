import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  static const String _apiKey = 'f76e0ec0f24a4915bfcdcaa800a1cb35';
  static const String _baseUrl =
      'https://newsapi.org/v2/everything?q=tennis&language=en&sortBy=publishedAt&apiKey=$_apiKey';

  Future<List<NewsModel>> fetchNews() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List articles = data['articles'];
      return articles.map((json) => NewsModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data. Status code: ${response.statusCode}');
    }
  }
}
