import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:project1/confige/constants.dart';

class SearchService {
  final String baseUrl = '${ApiConstants.baseUrl}/menu';

  Future<List<dynamic>> searchMenuItems(String query) async {
    final url = Uri.parse('$baseUrl/search?query=$query');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return jsonBody['menu_items'];
    } else {
      throw Exception('No results found');
    }
  }
}