import 'package:flutter/material.dart';
import '../../services/village_service.dart';
import 'village_detail_screen.dart';

class VillageScreen extends StatefulWidget {
  final int talukaId;
  final String talukaName;

  const VillageScreen({
    super.key,
    required this.talukaId,
    required this.talukaName,
  });

  @override
  State<VillageScreen> createState() =>
      _VillageScreenState();
}

class _VillageScreenState
    extends State<VillageScreen> {

  List villages = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadVillages();
  }

  Future<void> loadVillages() async {
    final data =
        await VillageService.getVillagesByTaluka(
      widget.talukaId,
    );

    setState(() {
      villages = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.talukaName),
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: villages.length,

              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),

                  child: ListTile(
                    leading: const Icon(
                      Icons.location_city,
                      color: Colors.blue,
                    ),

                    title: Text(
                      villages[index]['village_name'],
                    ),

                    subtitle: Text(
                      "Population: ${villages[index]['population'] ?? 0}",
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              VillageDetailScreen(
                            villageId:
                                villages[index]['id'],

                            villageName:
                                villages[index]
                                    ['village_name'],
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