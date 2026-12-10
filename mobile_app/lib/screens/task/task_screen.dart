import 'package:flutter/material.dart';
import '../../services/task_service.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() =>
      _TaskScreenState();
}

class _TaskScreenState
    extends State<TaskScreen> {

  List tasks = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {

    final data =
        await TaskService.getTasks();

    setState(() {
      tasks = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
      ),

      body: isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : ListView.builder(

              itemCount:
                  tasks.length,

              itemBuilder:
                  (context, index) {

                final task =
                    tasks[index];

                return Card(
                  margin:
                      const EdgeInsets.all(8),

                  child: ListTile(

                    title: Text(
                      task['title'],
                    ),

                    subtitle: Text(
                      task['description'] ?? "",
                    ),

                    trailing: Text(
                      task['status'],
                    ),
                  ),
                );
              },
            ),
    );
  }
}