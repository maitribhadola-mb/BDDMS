import 'package:flutter/material.dart';

import '../../services/project_service.dart';

class ProjectScreen extends StatefulWidget {
  final int villageId;

  const ProjectScreen({
    super.key,
    required this.villageId,
  });

  @override
  State<ProjectScreen> createState() =>
      _ProjectScreenState();
}

class _ProjectScreenState
    extends State<ProjectScreen> {

  List projects = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProjects();
  }

  Future<void> loadProjects() async {

    final data =
        await ProjectService.getProjects(
      widget.villageId,
    );

    setState(() {
      projects = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Projects"),
      ),

      body: isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : ListView.builder(

              itemCount:
                  projects.length,

              itemBuilder:
                  (context, index) {

                final project =
                    projects[index];

                return Card(
                  margin:
                      const EdgeInsets.all(8),

                  child: Padding(
                    padding:
                        const EdgeInsets.all(12),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          project[
                              'project_name'],
                          style:
                              const TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 8),

                        Text(
                          "Status: ${project['status']}",
                        ),

                        Text(
                          "Budget: ₹${project['budget']}",
                        ),

                        Text(
                          "Progress: ${project['progress']}%",
                        ),

                        const SizedBox(
                            height: 10),

                        LinearProgressIndicator(
                          value:
                              (project['progress'] ??
                                      0) /
                                  100,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}