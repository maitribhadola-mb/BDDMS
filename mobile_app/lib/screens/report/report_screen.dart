import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Reports"),
      ),

      body: Center(
        child: ElevatedButton(
          onPressed: () {

            showDialog(
              context: context,

              builder: (context) {
                return AlertDialog(
                  title:
                      const Text("Success"),

                  content: const Text(
                    "Report Generated Successfully",
                  ),

                  actions: [

                    TextButton(
                      onPressed: () {

                        Navigator.pop(
                            context);
                      },

                      child:
                          const Text(
                              "OK"),
                    ),
                  ],
                );
              },
            );
          },

          child: const Text(
            "Generate Report",
          ),
        ),
      ),
    );
  }
}