import 'dart:convert';
import 'package:http/http.dart' as http;

class ProjectService {
  static Future<List<dynamic>> getProjects(
      int villageId) async {
    try {
      final response = await http.get(
        Uri.parse(
          'http://localhost:5000/api/projects/village/$villageId',
        ),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return [];
    } catch (e) {
      print("Project API Error: $e");
      return [];
    }
  }
}
