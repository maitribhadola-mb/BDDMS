import 'package:flutter/material.dart';

import '../../services/taluka_service.dart';
import '../village/village_screen.dart';

class TalukaScreen extends StatefulWidget {
  const TalukaScreen({super.key});

  @override
  State<TalukaScreen> createState() =>
      _TalukaScreenState();
}

class _TalukaScreenState
    extends State<TalukaScreen> {

  List talukas = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTalukas();
  }

  Future<void> loadTalukas() async {

    final data =
        await TalukaService.getTalukas();

    setState(() {
      talukas = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Bharuch Talukas",
        ),
      ),

      body: isLoading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : ListView.builder(

              itemCount:
                  talukas.length,

              itemBuilder:
                  (context, index) {

                return Card(

                  child: ListTile(

                    leading: const Icon(
                      Icons.location_city,
                    ),

                    title: Text(
                      talukas[index]
                          ['taluka_name'],
                    ),

                    trailing: const Icon(
                      Icons
                          .arrow_forward_ios,
                    ),

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
VillageScreen(
  talukaId:
      talukas[index]['id'],

  talukaName:
      talukas[index]['taluka_name'],
),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}