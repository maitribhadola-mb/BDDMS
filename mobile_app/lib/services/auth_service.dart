import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static Future<dynamic> login(
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse(
        'http://localhost:5000/api/auth/login',
      ),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    return jsonDecode(response.body);
  }
}