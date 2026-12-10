import 'dart:convert';

import 'package:http/http.dart'
    as http;

class TalukaService {

  static Future<List<dynamic>>
      getTalukas() async {

    final response = await http.get(

      Uri.parse(
        "http://localhost:5000/api/talukas",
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