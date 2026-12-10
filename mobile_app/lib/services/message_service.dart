import 'dart:convert';
import 'package:http/http.dart' as http;

class MessageService {

  static Future<List<dynamic>>
      getMessages() async {

    final response = await http.get(
      Uri.parse(
        'http://localhost:5000/api/messages',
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