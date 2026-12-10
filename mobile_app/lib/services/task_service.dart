import 'dart:convert';

import 'package:http/http.dart'
    as http;

class TaskService {

  // GET TASKS

  static Future<List<dynamic>>
      getTasks() async {

    final response = await http.get(

      Uri.parse(
        'http://localhost:5000/api/tasks',
      ),
    );

    if (response.statusCode == 200) {

      return jsonDecode(
        response.body,
      );
    }

    return [];
  }

  // CREATE TASK

  static Future<dynamic>
      createTask({

    required String title,

    required String description,

    required int villageId,

    required String assignedBy,

    required String deadline,

  }) async {

    final response =
        await http.post(

      Uri.parse(
        'http://localhost:5000/api/tasks',
      ),

      headers: {
        'Content-Type':
            'application/json',
      },

      body: jsonEncode({

        'title': title,

        'description':
            description,

        'village_id':
            villageId,

        'assigned_by':
            assignedBy,

        'deadline':
            deadline,
      }),
    );

    return jsonDecode(
      response.body,
    );
  }

  // COMPLETE TASK

  static Future<dynamic>
      completeTask(
          int taskId) async {

    final response =
        await http.put(

      Uri.parse(
        'http://localhost:5000/api/tasks/complete/$taskId',
      ),
    );

    return jsonDecode(
      response.body,
    );
  }
}