import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomToast {
  static void showSuccess(String message) {
    CherryToast.success(
      title: Text(
        message,
        style: const TextStyle(color: Colors.black),
      ),
      animationType: AnimationType.fromTop,
      // animationDuration: Duration(milliseconds: 800),
      autoDismiss: true,
      toastDuration: const Duration(milliseconds: 3000),
    ).show(Get.context!);
  }

  static void showError(String message) {
    CherryToast.error(
      title: Text(
        message,
        style: const TextStyle(color: Colors.black),
      ),
      animationType: AnimationType.fromLeft,
      // animationDuration:const Duration(milliseconds: 800),
      autoDismiss: true,
      toastDuration: const Duration(milliseconds: 3000),
    ).show(Get.context!);
  }
}
