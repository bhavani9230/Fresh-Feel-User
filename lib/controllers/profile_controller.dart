import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import '../data/models/user_model.dart';
import '../data/repositories/firebase_auth_repo.dart';
import '../globals/globals.dart';
import '../routes/routes.dart';

class ProfileController extends GetxController {
  final FirebaseAuthRepo firebaseAuthRepo;
  ProfileController({required this.firebaseAuthRepo});

  final cartController = Get.find<CartControllerForCartScreen>();

  var name = "".obs;
  var profileUrl = "".obs;
  var email = "".obs;
  var phoneNumber = ''.obs;
  var address = "".obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserDetails();
    _listenToUserDetails();
  }

  Future<void> fetchUserDetails() async {
    try {
      UserModel user = await firebaseAuthRepo.getUserDetails(Globals.userId!);

      name.value = user.fullName;
      profileUrl.value = user.userImg;
      email.value = user.email;
    } catch (e) {
      print("Error fetching user details: $e");
    }
  }

  Future<void> updateUserDetails() async {
    try {
      isLoading.value = true;
      await firebaseAuthRepo.updateUserDetails(name.value, phoneNumber.value);
    } catch (e) {
      print("Error updating user details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await firebaseAuthRepo.logout();
      cartController.selectedAddress.value = '';
      Get.snackbar('Logout', 'Successfully logged out.');
      Get.offAllNamed(Routes.welcomescreen);
    } catch (error) {
      Get.snackbar('Logout Error', 'Failed to log out. Please try again.');
      print("Error during logout: $error");
    }
  }

  // String? validateName(String value) {
  //   if (value.length == 0) {
  //     return 'Name cannot be empty';
  //   } else if (value.length < 3) {
  //     return 'Name Contains Minimum 3 Characters';
  //   } else if (RegExp(r'[!@#<>?":`~;[\]\\|=+)(*&^%0-9]').hasMatch(value)) {
  //     return 'Name should not contain special characters or numbers';
  //   } else {
  //     return null;
  //   }
  // }

  String? validateName(String value) {
    // Check if the name contains special characters or numbers
    if (RegExp(r'[!@#<>?":`~;[\]\\|=+)(*&^%0-9]').hasMatch(value)) {
      return "Name  can't contains special characters";
    }
    // Check if the name is empty
    else if (value.isEmpty) {
      return 'Name cannot be empty';
    }
    // Check if the name is shorter than 3 characters
    else if (value.length < 3) {
      return 'Name contains minimum 3 characters';
    } else {
      return null;
    }
  }

  void _listenToUserDetails() {
    if (Globals.userId == null) return;

    Globals.firestore
        .collection('users')
        .doc(Globals.userId)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        final user = snapshot.data();
        name.value = user?['fullName'] ?? "";
        profileUrl.value = user?['userImg'] ?? "";
        email.value = user?['email'] ?? "";
        address.value = user?['address'] ?? "";
      }
    });
  }
}
