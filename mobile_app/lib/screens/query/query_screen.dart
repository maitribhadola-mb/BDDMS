import 'package:flutter/material.dart';

class QueryScreen extends StatelessWidget {
  const QueryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Request Update"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              decoration:
                  const InputDecoration(
                labelText: "Subject",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              maxLines: 4,
              decoration:
                  const InputDecoration(
                labelText: "Message",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Update Request Sent Successfully",
                    ),
                  ),
                );
              },
              child:
                  const Text("Send"),
            ),
          ],
        ),
      ),
    );
  }
}