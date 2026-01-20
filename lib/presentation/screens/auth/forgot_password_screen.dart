import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/login_controller.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/rounded_textfield.dart';

import '../../../controllers/profile_controller.dart';
import '../../../globals/globals.dart';
import '../../widgets/paraText.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final LoginController loginController = Get.find<LoginController>();
  final ProfileController profileController = Get.find<ProfileController>();

  final arguments = Get.arguments as Map<String, dynamic>;
  String? email;
  String? arg;

  var isButtonTapped = false.obs;

  @override
  void initState() {
    super.initState();
    loginController.isEmailSent.value = false; // Reset flag when screen loads
  }

  @override
  void dispose() {
    super.dispose();
    isButtonTapped.value = false;
  }

  @override
  Widget build(BuildContext context) {
    email = arguments['email'];
    arg = arguments['arg'];
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios),
            color: AppColors.primaryBlack,
          ),
          title: HeadText(
            text: "$arg Password",
            textColor: AppColors.primaryBlack,
            textSize: 20,
            textWeight: FontWeight.w600,
          ),
        ),
        body: Column(
          children: [
            // Main content
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HeadText(
                  //   text: "$arg Password",
                  //   textColor: AppColors.primaryBlack,
                  //   textSize: 20,
                  //   textWeight: FontWeight.w600,
                  // ),
                  //  const SizedBox(height: 10),
                  // // Instruction Text
                  // ParaText(
                  //   text: "Visit your inbox to find the password reset link.",
                  //   textSize: 14,
                  //   textColor: AppColors.primaryBlack,
                  // ),
                  const SizedBox(height: 26),
                  HeadText(
                    text: "Your Email",
                    textColor: AppColors.primaryBlack,
                    textSize: 16,
                    textWeight: FontWeight.w700,
                  ),
                  const SizedBox(height: 10),
                  // Email Text Field
                  RoundedTextField(
                    controller: loginController.forgotPasswordController,
                    onChanged: loginController.validateEmail,
                    errorText: loginController.isEmailValid.value
                        ? null
                        : "Please enter a valid email",
                    hintText: Globals.userId != null
                        ? profileController.email.value
                        : email,
                    readOnly: true,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            loginController.isLoading.value
                ? const Center(
                    child: CupertinoActivityIndicator(),
                  )
                : Obx(
                    () => ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.9,
                        child: MaterialButton(
                          color: AppColors.primaryGreen,
                          onPressed: () async {
                            if (!loginController.isButtonTapped.value) {
                              loginController.isButtonTapped.value =
                                  true; // Set to true when button is pressed
                              print(
                                  'Button tapped: Showing activity indicator');
                              try {
                                // Check if email is already available in profileController
                                if (profileController.email.value.isNotEmpty) {
                                  loginController.forgotPasswordController
                                      .text = profileController.email.value;

                                  // Call forgot password method
                                  await loginController.forgotPassword();
                                  Navigator.pop(
                                      context); // Close the dialog on success
                                } else {
                                  Get.snackbar(
                                    'Invalid Input',
                                    'Email not found. Please enter your email manually.',
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                }
                              } catch (e) {
                                print('Error during forgot password: $e');
                              } finally {
                                // Reset the button state
                                loginController.isButtonTapped.value = false;
                                print(
                                    'Button reset: Activity indicator should stop');
                              }
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 14.0, horizontal: 30.0),
                            child: loginController.isButtonTapped.value
                                ? CupertinoActivityIndicator(
                                    color: Colors.white)
                                : HeadText(
                                    text: "Reset Password",
                                    textSize: 18,
                                    textColor: AppColors.background,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),

            // : Obx(
            //     () => ClipRRect(
            //       borderRadius: BorderRadius.circular(12),
            //       child: SizedBox(
            //         width: MediaQuery.of(context).size.width *
            //             0.9, // Set desired width (80% of screen width)
            //         child: MaterialButton(
            //           color: AppColors.primaryGreen,
            //           onPressed: () async {
            //             if (!isButtonTapped.value) {
            //               isButtonTapped.value = true;
            //               if (profileController.email.value.isNotEmpty) {
            //                 // Pre-fill the email into the controller
            //                 loginController.forgotPasswordController.text =
            //                     profileController.email.value;
            //
            //                 // Call the method
            //                 await loginController.forgotPassword();
            //                 Navigator.pop(context);
            //               } else {
            //                 Get.snackbar(
            //                   'Invalid Input',
            //                   'Please provide valid details in all fields.',
            //                   snackPosition: SnackPosition.BOTTOM,
            //                 );
            //               }
            //             }
            //           },
            //           child: Padding(
            //             padding: const EdgeInsets.symmetric(
            //                 vertical: 14.0, horizontal: 30.0),
            //             child: isButtonTapped.value
            //                 ? CupertinoActivityIndicator(
            //                     color: Colors.white,
            //                   )
            //                 : HeadText(
            //                     text: "Reset Password",
            //                     textSize: 18,
            //                     textColor: AppColors.background,
            //                   ),
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}
