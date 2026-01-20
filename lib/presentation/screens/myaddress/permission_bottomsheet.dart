import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../../../controllers/home_controller.dart';


void showPermissionBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.4,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.location_off, size: 48, color: Colors.red),
            SizedBox(height: 16),
            Text(
              "Location Permission is Required",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              "Please enable location permissions in your settings to proceed.",
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Close the bottom sheet
                Navigator.pop(context);

                // Open the device location settings
                await Geolocator.openLocationSettings();

                // Wait until location services are enabled
                bool serviceEnabled = false;
                while (!serviceEnabled) {
                  await Future.delayed(Duration(seconds: 1));
                  serviceEnabled = await Geolocator.isLocationServiceEnabled();
                }

                // Check and request permissions again
                LocationPermission permission = await Geolocator.checkPermission();
                if (permission == LocationPermission.denied ||
                    permission == LocationPermission.deniedForever) {
                  permission = await Geolocator.requestPermission();
                  if (permission == LocationPermission.denied) {
                    Get.find<ProductController>().selectedLocation.value =
                        "Location permissions are denied.";
                    return;
                  }
                  if (permission == LocationPermission.deniedForever) {
                    Get.find<ProductController>().selectedLocation.value =
                        "Location permissions are permanently denied. Enable them in settings.";
                    return;
                  }
                }

                // After permissions are granted and location services are enabled, fetch the address
                await Get.find<ProductController>().fetchAddress();
              },
              child: Text("Grant"),
            ),
            SizedBox(height: 16),
          ],
        ),
      );
    },
  );
}










// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:permission_handler/permission_handler.dart';

// import '../../../controllers/home_controller.dart';

// void showPermissionBottomSheet(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//     ),
//     builder: (context) {
//       return Container(
//         height: MediaQuery.of(context).size.height * 0.4,
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(Icons.location_off, size: 48, color: Colors.red),
//             SizedBox(height: 16),
//             Text(
//               "Location Permission is Required",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 10),
//             Text(
//               "Please enable location permissions in your settings to proceed.",
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () async {
//                 // Close the bottom sheet
//                 Navigator.pop(context);
//                 // Open the device location settings
//                 await Geolocator.openLocationSettings();

//                  // Wait a moment before trying to fetch the address again
//                 await Future.delayed(Duration(seconds: 1));

//                 // Re-fetch the address after permission is granted
//                 await Get.find<ProductController>().fetchAddress();
                
//                 // // Open the app settings for permission update
//                 // openAppSettings();
//               },
//               child: Text("Grant"),
//             ),
//             SizedBox(height: 16),
//           ],
//         ),
//       );
//     },
//   );
// }