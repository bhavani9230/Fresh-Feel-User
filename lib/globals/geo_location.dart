import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  Position? position;

  /// Requests permission, gets the current location, and converts it to an address
  Future<void> getLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print("Location services are disabled. Please enable them.");
        return;
      }

      // Check and request permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print("Location permissions are denied.");
          return;
        }
        if (permission == LocationPermission.deniedForever) {
          print(
              "Location permissions are permanently denied. Please enable them in settings.");
          return;
        }
      }

      // Get the current position
      position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      if (position != null) {
        print("Latitude: ${position!.latitude}, Longitude: ${position!.longitude}");

        // Convert coordinates to address
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position!.latitude,
          position!.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          String address =
              "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
          print("Address: $address");
        }
      }
    } catch (e) {
      print("An error occurred: $e");
    }
  }
}
