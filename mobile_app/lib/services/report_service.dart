import 'dart:convert';
import 'package:http/http.dart' as http;

class ReportService {

  static Future<List<dynamic>>
      getReports() async {

    final response = await http.get(
      Uri.parse(
        'http://localhost:5000/api/reports',
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(
        response.body,
      );
    }

    return [];
  }
}