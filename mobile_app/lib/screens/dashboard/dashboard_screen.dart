import 'package:flutter/material.dart';
import '../taluka/taluka_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BDDMS Dashboard"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,

          children: [

            // TOTAL VILLAGES CARD
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const TalukaScreen(),
                  ),
                );
              },

              child: dashboardCard(
                "Total Villages",
                "650",
                Colors.green,
              ),
            ),

            dashboardCard(
              "Projects",
              "1200",
              Colors.blue,
            ),

            dashboardCard(
              "Ongoing",
              "280",
              Colors.orange,
            ),

            dashboardCard(
              "Delayed",
              "70",
              Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}

Widget dashboardCard(
  String title,
  String value,
  Color color,
) {
  return Card(
    elevation: 5,

    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        Text(
          value,

          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}