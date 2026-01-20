import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/presentation/screens/auth/welcome_screen.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

import '../myaddress/permission_bottomsheet.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/OnBoard 1.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Logo and text
                Column(
                  children: [
                    Image.asset('assets/images/VectorLef.png'),
                    HeadText(
                      text: 'A taste of home\nawaits',
                      textSize: 41,
                      textWeight: FontWeight.w600,
                      textColor: AppColors.background,
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
                const SizedBox(height: 10),
                // Get Started button
                InkWellButton(
                  text: "Get Started",
                  onPressed: () async {
                    // Check if location services are enabled
                    bool serviceEnabled =
                        await Geolocator.isLocationServiceEnabled();

                    if (!serviceEnabled) {
                      // Show bottom sheet if location services are disabled
                      showPermissionBottomSheet(Get.context!);
                    } else {
                      // Navigate to the WelcomeScreen if location services are enabled
                      Get.off(() => WelcomeScreen());
                    }
                  },
                ),

                const SizedBox(height: 40), // Add space below the button
              ],
            ),
          ),
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:vavfoods/constants/app_colors.dart';
// import 'package:vavfoods/presentation/screens/auth/welcome_screen.dart';
// import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
// import 'package:vavfoods/presentation/widgets/mytext.dart';
// import 'package:geolocator/geolocator.dart';

// import '../myaddress/permission_bottomsheet.dart'; // Add this for location check

// class OnboardingScreen extends StatefulWidget {
//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           width: double.infinity,
//           height: double.infinity,
//           decoration: BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage('assets/images/OnBoard 1.jpg'),
//               fit: BoxFit.cover,
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 // Logo and text
//                 Column(
//                   children: [
//                     Image.asset('assets/images/VectorLef.png'),
//                     HeadText(
//                       text: 'A taste of home\nawaits',
//                       textSize: 41,
//                       textWeight: FontWeight.w600,
//                       textColor: AppColors.background,
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 // Get Started button
//                 InkWellButton(
//                   text: "Get Started",
//                   onPressed: () async {
//                     // Check if location services are enabled
//                     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//                     if (!serviceEnabled) {
//                       // Show the permission bottom sheet when location services are off
//                       showPermissionBottomSheet(context);
//                     } else {
//                       // Check for location permission
//                       LocationPermission permission = await Geolocator.checkPermission();
//                       if (permission == LocationPermission.denied ||
//                           permission == LocationPermission.deniedForever) {
//                         // Show permission bottom sheet if permission is denied
//                         showPermissionBottomSheet(context);
//                       } else {
//                         // If location permission is granted, navigate to WelcomeScreen
//                         Get.off(() => WelcomeScreen());
//                       }
//                     }
//                   },
//                 ),
//                 const SizedBox(height: 40), // Add space below the button
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }











// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:vavfoods/constants/app_colors.dart';
// import 'package:vavfoods/presentation/screens/auth/welcome_screen.dart';
// import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
// import 'package:vavfoods/presentation/widgets/mytext.dart';

// class OnboardingScreen extends StatefulWidget {
//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           width: double.infinity,
//           height: double.infinity,
//           decoration: BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage('assets/images/OnBoard 1.jpg'),
//               fit: BoxFit.cover,
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 // Logo and text
//                 Column(
//                   children: [
//                     Image.asset('assets/images/VectorLef.png'),
                
//                     HeadText(
//                       text: 'A taste of home\nawaits',
//                       textSize: 41,
//                       textWeight: FontWeight.w600,
//                       textColor: AppColors.background,
//                       textAlign: TextAlign.center,
//                     )
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 // Get Started button
//                 InkWellButton(text: "Get Started", onPressed: () {
//                   Get.off(() => WelcomeScreen());
//                 }),

//                 const SizedBox(height: 40), // Add space below the button
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
