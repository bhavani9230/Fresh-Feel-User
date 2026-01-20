import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:vavfoods/data/repositories/firebase_auth_repo.dart';
import 'package:vavfoods/routes/routes.dart';

import '../data/models/user_model.dart';
import '../presentation/widgets/custom_snackbar.dart';

class SignupController extends GetxController {
  final FirebaseAuthRepo firebaseAuthRepo;

  SignupController({required this.firebaseAuthRepo});
  var isLoading = false.obs;
  var toggleIcon = false.obs;

  final usersList = <UserModel>[].obs;

  // Form controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Observable variables
  var isNameValid = true.obs;
  var isEmailValid = true.obs;

  var isPasswordValid = true.obs;

  var obscureText = true.obs;
  var obscureTextConfirmPassword = true.obs;
  var isConfirmPasswordValid = true.obs;

  RxBool isTermsAccepted = true.obs;



  // Method to toggle password visibility
  void togglePasswordVisibility() {
    obscureText.value = !obscureText.value;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Method to check if user exists
  Future<bool> isUserExist(String email) async {
    List<UserModel> users = await firebaseAuthRepo.fetchUsersFromFirebase();
    return users.any((user) => user.email == email);
  }

  // Validation methods
  void validateName(String value) => isNameValid.value =
      value.isNotEmpty && RegExp(r'^[a-zA-Z\s]{2,20}$').hasMatch(value);
  void validateEmail(String value) => isEmailValid.value = value.isNotEmpty &&
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$')
          // RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
          .hasMatch(value);

  void validatePassword(String value) => isPasswordValid.value = value
          .isNotEmpty &&
      RegExp(r"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%?&])[A-Za-z\d@$!%?&]{6,20}$")
          .hasMatch(value);


  void toggleConfirmPasswordVisibility() {
    obscureTextConfirmPassword.value = !obscureTextConfirmPassword.value;
  }

  // Validate the confirm password
  void validateConfirmPassword() {
    isConfirmPasswordValid.value =
        confirmPasswordController.text == passwordController.text;
  }

  Future<void> signup() async {
    try {
      isLoading.value = true;
      //check the user is already exixts or not
      bool userExists = await isUserExist(emailController.text.trim());
      if (userExists) {
        CustomToast.showError('The user with ${emailController.text} already exists');
        return;
      }
      usersList.value = await firebaseAuthRepo.signup(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      if (usersList.value != null) {
        CustomToast.showSuccess('Verification email sent\n${nameController.text.trim()} check the mail to verify');
        nameController.clear();
        emailController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        Get.toNamed(Routes.login);
      }
    } on Exception catch (e) {
      if (e.toString().contains("already registered")) {
        CustomToast.showError('The email is already registered. Please use another email.');
      } else {
        Get.snackbar('Error', 'Failed to sign up: $e');
      }
      print("Error in the signup controller: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
