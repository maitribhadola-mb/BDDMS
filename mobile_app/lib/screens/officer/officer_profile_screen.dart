import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OfficerProfileScreen extends StatelessWidget {
  const OfficerProfileScreen({super.key});

  Future<void> openWhatsApp() async {

    String phone = "919876543210";

    String message =
        "Hello Sir, Please provide the latest project update.";

    final Uri whatsappUrl = Uri.parse(
      "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
    );

    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(
        whatsappUrl,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Village Officer"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 50,
              child: Icon(
                Icons.person,
                size: 50,
              ),
            ),

            const SizedBox(height: 20),

            const ListTile(
              leading: Icon(Icons.person),
              title: Text("Rajesh Patel"),
            ),

            const ListTile(
              leading: Icon(Icons.phone),
              title: Text("9876543210"),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: openWhatsApp,

              icon: const Icon(Icons.message),

              label: const Text(
                "WhatsApp Officer",
              ),
            ),
          ],
        ),
      ),
    );
  }
}