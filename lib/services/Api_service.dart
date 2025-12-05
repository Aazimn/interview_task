import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:interview_task/models/itemss.dart';

class ApiService {
  final String baseUrl = "https://faheemkodi.github.io/mock-menu-api/menu.json"; // e.g. https://example.com/api

  Future<MenuResponse?> fetchMenu() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        return MenuResponse.fromJson(json.decode(response.body));
      } else {
        print("Error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("API Error: $e");
      return null;
    }
  }
}