import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../services/gps_service.dart';

class GPSScreen extends StatefulWidget {
  const GPSScreen({super.key});

  @override
  State<GPSScreen> createState() =>
      _GPSScreenState();
}

class _GPSScreenState
    extends State<GPSScreen> {

  Position? position;

  bool loading = false;

  Future<void> getLocation() async {

    setState(() {
      loading = true;
    });

    position =
        await GPSService
            .getCurrentLocation();

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("GPS Verification"),
      ),

      body: Center(

        child: loading

            ? const CircularProgressIndicator()

            : Column(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  ElevatedButton(
                    onPressed:
                        getLocation,

                    child: const Text(
                      "Get GPS Location",
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  if (position != null)

                    Column(
                      children: [

                        Text(
                          "Latitude: ${position!.latitude}",
                        ),

                        Text(
                          "Longitude: ${position!.longitude}",
                        ),

                        const Text(
                          "Verified ✅",
                        ),
                      ],
                    )
                ],
              ),
      ),
    );
  }
}