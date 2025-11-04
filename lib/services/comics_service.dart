import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/comic.dart';

class ComicsService {
  final String _baseUrl = 'https://api.jikan.moe/v4';

  Future<List<Comic>> getComics() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/top/manga'),
    );

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      final List<dynamic> mangaList = jsonResponse['data'];

      return mangaList.map((mangaData) {
        final title = mangaData['title'] ?? 'No Title';

        String author = 'Unknown Author';
        if (mangaData['authors'] != null && mangaData['authors'].isNotEmpty) {
          author = mangaData['authors'][0]['name'] ?? 'Unknown Author';
        }

        final coverUrl = mangaData['images']?['jpg']?['image_url'] ?? '';

        return Comic(
          title: title,
          author: author,
          coverUrl: coverUrl,
        );
      }).toList();
    } else {
      throw Exception('Failed to load comics');
    }
  }
}
