import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../widgets/mytext.dart';
import '../../widgets/paraText.dart';

void showServiceUnavailableBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape:const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          height: 400, // Adjust this height as needed
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              Image.asset(
                'assets/images/location-off.png',
                height: 100,
                width: 100,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: HeadText(
                  text:
                  "Oops! We currently do not provide services at your location.",
                  textAlign: TextAlign.center,
                  textColor: AppColors.primaryBlack,
                  textSize: 18,
                  textWeight: FontWeight.w700,
                  isTextOverflow: false,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ParaText(
                  text:
                  "Feel free to explore the app, or book for another location by entering a manual address.",
                  textAlign: TextAlign.center,
                  textSize: 14,
                  textColor: AppColors.secondaryBlack,
                  isTextOverflow: false,
                ),
              ),
              const SizedBox(height: 60),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Close the modal bottom sheet
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    },
  );
}
