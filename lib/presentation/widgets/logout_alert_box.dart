import 'package:flutter/material.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

void showLogoutDialog(BuildContext context, VoidCallback onLogout) {
  showDialog(
    context: context,
    barrierDismissible:
        false, // Prevents closing the dialog when tapping outside
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Border radius of the dialog
        ),
        title: HeadText(
          text: 'Are you Sure',
          textSize: 14,
          textWeight: FontWeight.w500,
          textColor: AppColors.primaryBlack,
        ),
        content: HeadText(
          text: 'Do you really want to logout?',
          textSize: 14,
          textWeight: FontWeight.w500,
          textColor: AppColors.primaryBlack,
        ),
        actions: <Widget>[
          TextButton(
            child: HeadText(
              text: 'Cancel',
              textWeight: FontWeight.w700,
              textSize: 15,
              textColor: AppColors.primaryGreen,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: HeadText(
              text: 'LogOut',
              textSize: 15,
              textColor: AppColors.redColor,
              textWeight: FontWeight.w700,
            ),
            onPressed: () {
              Navigator.of(context).pop();
              onLogout();
            },
          ),
        ],
      );
    },
  );
}
