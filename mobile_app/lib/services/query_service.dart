import 'dart:convert';
import 'package:http/http.dart' as http;

class QueryService {

  static Future<List<dynamic>>
      getQueries() async {

    final response = await http.get(
      Uri.parse(
        "http://localhost:5000/api/queries",
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }
}