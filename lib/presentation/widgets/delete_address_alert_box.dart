import 'package:flutter/material.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

Future<void> showConfirmDeleteDialog(
    BuildContext context, VoidCallback onDelete) async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: HeadText(
          text: 'Delete Address',
          textSize: 18,
          textWeight: FontWeight.w500,
          textColor: AppColors.primaryGreen,
        ),
        content: HeadText(
          isTextOverflow: false,
          text: 'Are you sure you want to delete this address?',
          textSize: 16,
          textWeight: FontWeight.w500,
          textColor: AppColors.primaryBlack,
        ),
        actions: [
          TextButton(
            child: HeadText(
              text: 'No',
              textWeight: FontWeight.w700,
              textSize: 16,
              textColor: AppColors.redColor,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: HeadText(
              text: 'Yes',
              textSize: 16,
              textColor: AppColors.primaryGreen,
              textWeight: FontWeight.w700,
            ),
            onPressed: () {
              Navigator.of(context).pop();
              onDelete();
              CustomToast.showSuccess('Addreess successfully deleted');
            },
          ),
        ],
      );
    },
  );
}
