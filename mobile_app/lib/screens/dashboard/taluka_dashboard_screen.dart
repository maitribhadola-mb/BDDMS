import 'package:flutter/material.dart';

class TalukaDashboardScreen extends StatelessWidget {
  const TalukaDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Taluka Officer Dashboard"),
      ),
      body: ListView(
        children: const [
          ListTile(title: Text("My Villages")),
          ListTile(title: Text("Tasks")),
          ListTile(title: Text("Queries")),
          ListTile(title: Text("Messages")),
          ListTile(title: Text("Project Updates")),
        ],
      ),
    );
  }
}