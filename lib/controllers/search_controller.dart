import 'dart:async';
import 'package:get/get.dart';

class CustomSearchController extends GetxController {
  final List<String> searchOptions = ["bottles", "fruits", "vegetables"];
  RxInt currentIndex = 0.obs; // Use RxInt to make it observable
  late Timer _timer;

  @override
  void onInit() {
    super.onInit();
    startPlaceholderRotation();
  }

  @override
  void onClose() {
    _timer.cancel(); // Cancel the timer when the controller is disposed
    super.onClose();
  }

  void startPlaceholderRotation() {
    _timer = Timer.periodic(Duration(seconds: 2), (timer) {
      currentIndex.value = (currentIndex.value + 1) % searchOptions.length;
    });
  }
}
