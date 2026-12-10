import 'package:geolocator/geolocator.dart';

class GPSService {

  static Future<Position>
      getCurrentLocation() async {

    LocationPermission permission =
        await Geolocator.requestPermission();

    return await Geolocator
        .getCurrentPosition(
      desiredAccuracy:
          LocationAccuracy.high,
    );
  }
}