import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Village Map",
        ),
      ),

      body: FlutterMap(

        options: const MapOptions(

          initialCenter:
              LatLng(
            21.7051,
            72.9959,
          ),

          initialZoom: 12,
        ),

        children: [

          TileLayer(

            urlTemplate:
                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          ),

          MarkerLayer(

            markers: [

              Marker(

                point: const LatLng(
                  21.7051,
                  72.9959,
                ),

                child: const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}