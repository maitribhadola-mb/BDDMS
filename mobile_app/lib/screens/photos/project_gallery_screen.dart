import 'package:flutter/material.dart';

class ProjectGalleryScreen extends StatelessWidget {
  const ProjectGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Project Gallery"),
      ),

      body: GridView.builder(

        padding: const EdgeInsets.all(10),

        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),

        itemCount: 8,

        itemBuilder: (context, index) {

          return Card(
            child: Container(
              color: Colors.grey[300],

              child: const Center(
                child: Icon(
                  Icons.image,
                  size: 50,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}