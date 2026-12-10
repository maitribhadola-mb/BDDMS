import 'dart:convert';
import 'package:http/http.dart' as http;

class VillageService {

  static Future<List<dynamic>>
      getVillagesByTaluka(
          int talukaId) async {

    final response = await http.get(
      Uri.parse(
        'http://localhost:5000/api/villages/taluka/$talukaId',
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }
}
