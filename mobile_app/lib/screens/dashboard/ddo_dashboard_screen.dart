import 'package:flutter/material.dart';

class DDODashboardScreen extends StatelessWidget {
  const DDODashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DDO Dashboard"),
      ),
      body: ListView(
        children: const [
          ListTile(title: Text("Manage Talukas")),
          ListTile(title: Text("Manage Villages")),
          ListTile(title: Text("Tasks")),
          ListTile(title: Text("Queries")),
          ListTile(title: Text("Messages")),
          ListTile(title: Text("Reports")),
        ],
      ),
    );
  }
}