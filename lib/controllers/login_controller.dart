import 'package:cherry_toast/cherry_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/address_controller.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/controllers/wishlist_controller.dart';
import 'package:vavfoods/data/repositories/firebase_auth_repo.dart';
import 'package:vavfoods/globals/cart_globals.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';
import 'package:vavfoods/routes/routes.dart';

import 'orders_controller.dart';

class LoginController extends GetxController {
  final FirebaseAuthRepo firebaseAuthRepo;
  LoginController({required this.firebaseAuthRepo});

  final exploreCardController = Get.find<ExploreCardController>();
  final wishlistController = Get.find<WishlistController>();
  OrdersController? ordersController;

  final isLoading = false.obs;
  // Observable for password visibility
  var isPasswordVisible = false.obs;
  RxBool isEmailSent = false.obs;
  var isButtonTapped = false.obs;

  // Text editing controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Forgot Email COntroller

  final forgotPasswordController = TextEditingController();

  // Observables for validation states
  var isEmailValid = true.obs;
  var isPasswordValid = true.obs;
  var obscureText = true.obs;

  // Method to toggle password visibility
  void togglePasswordVisibility() {
    obscureText.value = !obscureText.value;
  }

  // Method to validate email
  void validateEmail(String value) => isEmailValid.value = value.isNotEmpty &&
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
          .hasMatch(value);

  // Method to validate password
  void validatePassword(String value) => isPasswordValid.value = value
          .isNotEmpty &&
      RegExp(r"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%?&])[A-Za-z\d@$!%?&]{8,}$")
          .hasMatch(value);

  // Method to handle form submission
  // Future<void> login() async {
  //   if (emailController.text.isEmpty || passwordController.text.isEmpty) {
  //     Get.snackbar(
  //       'Invalid Input',
  //       'Email and password are required.',
  //     );
  //     return;
  //   }
  //   try {
  //     isLoading.value = true;
  //     UserCredential? userCredential = await firebaseAuthRepo.login(
  //       emailController.text.trim(),
  //       passwordController.text.trim(),
  //     );
  //     if (userCredential != null) {
  //       Get.snackbar(
  //         'Success',
  //         'Login Successful',
  //         snackPosition: SnackPosition.BOTTOM,
  //       );
  //       CartGlobals.cartItems.clear();
  //       CartGlobals.productCartData.clear();
  //       await exploreCardController.fetchCartItems();
  //       wishlistController.fetchWishlist();
  //       ordersController = Get.find<OrdersController>();
  //
  //       // Fetch user's address if `addressId` exists
  //       String? addressId =
  //           userCredential.user?.uid; // Assuming addressId comes from UID
  //       if (addressId != null && addressId.isNotEmpty) {
  //         await ordersController!.fetchUserAddressById(addressId);
  //       }
  //
  //       Get.offAllNamed(Routes.tab);
  //     }
  //
  //     emailController.clear();
  //     passwordController.clear();
  //   } catch (e) {
  //     Get.snackbar(
  //       'Login Error',
  //       e.toString().replaceAll('Exception: ', ''),
  //     );
  //     print("Error in the login controller: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Import the cherry_toast package
  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Invalid Input',
        'Email and password are required.',
      );
      return;
    }
    try {
      isLoading.value = true;
      UserCredential? userCredential = await firebaseAuthRepo.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      if (userCredential != null) {
        Get.snackbar(
          'Success',
          'Login Successful',
          snackPosition: SnackPosition.BOTTOM,
        );
        CartGlobals.cartItems.clear();
        CartGlobals.productCartData.clear();
        await exploreCardController.fetchCartItems();
        wishlistController.fetchWishlist();
        ordersController = Get.find<OrdersController>();

        // Fetch user's address if addressId exists
        String? addressId =
            userCredential.user?.uid; // Assuming addressId comes from UID
        if (addressId != null && addressId.isNotEmpty) {
          await ordersController!.fetchUserAddressById(addressId);
        }

        // Clear previous address data
        Get.find<CartController>().selectedAddress.value = "";
        Get.find<AddLocationController>().userAddresses.clear();

        Get.offAllNamed(Routes.tab);
      }
    } on FirebaseAuthException catch (e) {
      // Handle specific Firebase authentication exceptions
      if (e.code == 'user-not-found') {
        Get.snackbar(
          'Login Error',
          'No user found for that email.',
        );
      } else if (e.code == 'wrong-password') {
        Get.snackbar(
          'Login Error',
          'Incorrect password provided for that user.',
        );
      } else {
        Get.snackbar(
          'Login Error',
          e.message ?? 'An error occurred during login.',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Login Error',
        e.toString().replaceAll('Exception: ', ''),
      );
      print("Error in the login controller: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> forgotPassword() async {
    if (forgotPasswordController.text.isEmpty) {
      print('Forgot password error: Email input is empty');
      Get.snackbar(
        'Invalid Input',
        'A valid email is required.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (isEmailSent.value) {
      print('Forgot password error: Email already sent');
      CustomToast.showError(
          'A reset password email has already been sent. Please check your inbox.');
      return;
    }

    try {
      isLoading.value = true; // Show loading indicator
      String email = forgotPasswordController.text.trim();

      print('Attempting to send forgot password email to: $email');

      await firebaseAuthRepo.forgotPassword(email);
      CustomToast.showSuccess(
          'An email has been sent to $email to reset your password.');
      isEmailSent.value = true;

      forgotPasswordController.clear(); // Clear the controller after success
    } catch (e) {
      print('Error in forgotPassword: $e');
      CustomToast.showError(
          'Failed to send reset email. ${e.toString().replaceAll('Exception: ', '')}');
    } finally {
      isLoading.value = false; // Reset loading state
      isButtonTapped.value = false; // Ensure the button state is reset
    }
  }

  // Future<void> forgotPassword() async {
  //   if (forgotPasswordController.text.isEmpty) {
  //     print('Email input is empty');
  //     Get.snackbar(
  //       'Invalid Input',
  //       'A valid email is required.',
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return;
  //   }
  //
  //   try {
  //     isLoading.value = true;
  //     String email = forgotPasswordController.text.trim();
  //
  //     print('Attempting to send forgot password email to: $email');
  //
  //     await firebaseAuthRepo.forgotPassword(email);
  //     CustomToast.showSuccess(
  //         'An email has been sent to $email to reset your password.');
  //     isEmailSent.value = true;
  //     forgotPasswordController.clear();
  //   } catch (e) {
  //     print('Error in forgotPassword: $e');
  //     CustomToast.showError(
  //         'Failed to send reset email. ${e.toString().replaceAll('Exception: ', '')}');
  //   } finally {
  //     isLoading.value = false;
  //     isButtonTapped.value = false;
  //   }
  // }

  // Future<void> forgotPassword() async {
  //   if (forgotPasswordController.text.isEmpty) {
  //     Get.snackbar(
  //       'Invalid Input',
  //       'A valid email is required.',
  //     );
  //     return;
  //   }
  //
  //   if (isEmailSent.value) {
  //     CustomToast.showError(
  //         'A reset password email has already been sent. Please check your inbox.');
  //     return;
  //   }
  //
  //   try {
  //     isLoading.value = true;
  //     String email = forgotPasswordController.text.trim();
  //
  //     await firebaseAuthRepo.forgotPassword(email);
  //     CustomToast.showSuccess(
  //         'An email has been sent to $email to reset your password.');
  //     isEmailSent.value = true;
  //     forgotPasswordController.clear(); // Clear after feedback
  //   } catch (e) {
  //     CustomToast.showError(
  //         'Failed to send reset email. ${e.toString().replaceAll('Exception: ', '')}');
  //   } finally {
  //     isLoading.value = false;
  //     isButtonTapped.value = false; // Ensure the button state is reset
  //   }
  // }

  //google sign in

  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;
      bool loginSuccess = await firebaseAuthRepo.loginWithGoogle();

      if (loginSuccess) {
        CustomToast.showSuccess('Login with Google Account Successfully');
        // Get.toNamed(Routes.tab);
        CartGlobals.cartItems.clear();
        CartGlobals.productCartData.clear();
        await exploreCardController.fetchCartItems();
        wishlistController.fetchWishlist();
        Get.offAllNamed(Routes.tab);
      } else {
        CustomToast.showError('Google sign-in was canceled.');
      }
    } catch (e) {
      CustomToast.showError('Failed to login with Google: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    forgotPasswordController.clear();
    super.onClose();
  }
}
