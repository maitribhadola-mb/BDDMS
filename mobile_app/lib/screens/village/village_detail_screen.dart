import 'package:flutter/material.dart';
import '../project/project_screen.dart';
import '../query/query_screen.dart';
import '../task/task_screen.dart';
import '../report/report_screen.dart';
import '../officer/officer_profile_screen.dart';
import '../photos/photo_upload_screen.dart';
import '../photos/project_gallery_screen.dart';
import '../gps/gps_screen.dart';
import '../maps/map_screen.dart';

class VillageDetailScreen extends StatelessWidget {

  final int villageId;
  final String villageName;

  const VillageDetailScreen({
    super.key,
    required this.villageId,
    required this.villageName,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(villageName),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Village Information",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            infoTile("Population", "5500"),
            infoTile("Village Officer", "Rajesh Patel"),
            infoTile("Mobile", "9876543210"),

            const SizedBox(height: 25),

            summaryCard(
              "Completed Works",
              "34",
              Colors.green,
            ),

            summaryCard(
              "Ongoing Works",
              "8",
              Colors.orange,
            ),

            summaryCard(
              "Upcoming Works",
              "5",
              Colors.blue,
            ),

            const SizedBox(height: 30),

            // View Projects
            fullButton(
              context,
              "View Projects",
              ProjectScreen(
  villageId: villageId,
),
            ),

            // Request Update
            fullButton(
              context,
              "Request Update",
              const QueryScreen(),
            ),

            // Assign Task
            fullButton(
              context,
              "Assign Task",
              const TaskScreen(),
            ),

            // Officer Profile
            fullButton(
              context,
              "Officer Profile",
              const OfficerProfileScreen(),
            ),

            // Generate Report
            fullButton(
              context,
              "Generate Report",
              const ReportScreen(),
            ),

            // Upload Photo
            fullButton(
              context,
              "Upload Photo",
              const PhotoUploadScreen(),
            ),

            // Project Gallery
            fullButton(
              context,
              "Project Gallery",
              const ProjectGalleryScreen(),
            ),

            // GPS Verification
            fullButton(
              context,
              "GPS Verification",
              const GPSScreen(),
            ),

            // Map View
            fullButton(
              context,
              "Map View",
              const MapScreen(),
            ),
          ],
        ),
      ),
    );
  }
}

Widget fullButton(
  BuildContext context,
  String title,
  Widget page,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),

    child: SizedBox(
      width: double.infinity,

      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => page,
            ),
          );
        },

        child: Text(title),
      ),
    ),
  );
}

Widget infoTile(
  String title,
  String value,
) {
  return ListTile(
    title: Text(title),
    subtitle: Text(value),
  );
}

Widget summaryCard(
  String title,
  String value,
  Color color,
) {
  return Card(
    color: color.withOpacity(0.2),

    child: ListTile(
      title: Text(title),

      trailing: Text(
        value,

        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    ),
  );
}