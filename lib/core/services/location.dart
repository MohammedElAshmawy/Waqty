import 'package:geolocator/geolocator.dart';

class YourLocation{

  static Future<void> getLocation() async {
    LocationPermission permission;
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print(1);
      // Location services are disabled, handle accordingly
      return;
    }

    // Check if the app has permission to access the location
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.deniedForever) {
      print(2);
      // Location permissions are permanently denied, handle accordingly
      return;
    }

    if (permission == LocationPermission.denied) {
      // Location permissions are denied, request permissions
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        print(3);
        // Location permissions are denied, handle accordingly
        return;
      }
    }

    // Get the user's current location
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    // Print the latitude and longitude
    print('Latitude: ${position.latitude}');
    print('Longitude: ${position.longitude}');
  }
}