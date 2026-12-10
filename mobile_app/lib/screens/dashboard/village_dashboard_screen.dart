import 'package:flutter/material.dart';

class VillageDashboardScreen extends StatelessWidget {
  const VillageDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Village Officer Dashboard"),
      ),
      body: ListView(
        children: const [
          ListTile(title: Text("My Projects")),
          ListTile(title: Text("My Tasks")),
          ListTile(title: Text("Messages")),
          ListTile(title: Text("Upload Photo")),
          ListTile(title: Text("Project Updates")),
        ],
      ),
    );
  }
}