import 'dart:convert';
import 'package:http/http.dart' as http;

class FeedApi {
  final base = "https://test-api-jlbn.onrender.com/v1/feed";

  Future<Map<String, dynamic>> fetchFeed() async {
    final response = await http.get(Uri.parse(base));

    if (response.statusCode != 200) {
      throw Exception("Feed error: ${response.statusCode}");
    }

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> fetchDetails(String id) async {
    final url = "$base/details?id=$id";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Details error: ${response.statusCode}");
    }

    return jsonDecode(response.body);
  }
}
