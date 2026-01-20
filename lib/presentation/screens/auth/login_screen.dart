import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/login_controller.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/textfield.dart';
import 'package:vavfoods/routes/routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController controller = Get.find<LoginController>();
  final formKey = GlobalKey<FormState>();

  RxBool isObsecure = true.obs;

  @override
  void initState() {
    super.initState();
    // Clear the text fields when the page is re-entered
    controller.emailController.clear();
    controller.passwordController.clear();

    // Delay the resetting of the validation state until after the first build
    Future.delayed(Duration.zero, () {
      if (mounted) {
        controller.isEmailValid.value = true;
        controller.isPasswordValid.value = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Obx(() => Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 100), // To push the content down
                        // Title "Login"
                        const HeadText(
                          text: 'Login',
                          textSize: 26,
                          textWeight: FontWeight.w600,
                        ),
                        // Subtitle
                        const ParaText(
                          text: 'Enter your email and password',
                          textSize: 16,
                          textWeight: FontWeight.w400,
                        ),
                        const SizedBox(height: 32),
                        Theme(
                          data: Theme.of(context).copyWith(
                            inputDecorationTheme: InputDecorationTheme(
                              labelStyle:
                                  TextStyle(color: AppColors.primaryGreen),
                              hintStyle:
                                  TextStyle(color: AppColors.primaryBlack),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide:
                                    BorderSide(color: AppColors.primaryBlack),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.primaryBlack, width: 2.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.redColor, width: 2.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.redColor, width: 2.0),
                              ),
                            ),
                          ),
                          child: TextFormField(
                            controller: controller.emailController,
                            onChanged: (value) {
                              controller.validateEmail(value);
                            },
                            decoration: InputDecoration(
                              labelText: 'Email',
                              hintText: 'Enter your Email',
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: AppColors.primaryGreen,
                              ), // Changed 'prefix' to 'prefixIcon'
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              errorText: controller.isEmailValid.value
                                  ? null
                                  : "Please enter a valid email",
                            ),
                          ),
                        ),

                        // Email TextFormField
                        // HeadText(
                        //   text: 'Email',
                        //   textSize: 16,
                        //   textWeight: FontWeight.w600,
                        //   textColor: AppColors.secondaryBlack,
                        // ),
                        // CustomTextField(
                        //   controller: controller.emailController,
                        //   onChanged: controller.validateEmail,
                        //   errorText: controller.isEmailValid.value
                        //       ? null
                        //       : "Please enter a valid email",
                        // ),
                        const SizedBox(height: 20),
                        Theme(
                          data: Theme.of(context).copyWith(
                            inputDecorationTheme: InputDecorationTheme(
                              labelStyle:
                                  TextStyle(color: AppColors.primaryGreen),
                              hintStyle:
                                  TextStyle(color: AppColors.primaryBlack),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide:
                                    BorderSide(color: AppColors.primaryBlack),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.primaryBlack, width: 2.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.redColor, width: 2.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.redColor, width: 2.0),
                              ),
                            ),
                          ),
                          child: TextFormField(
                            controller: controller.passwordController,
                            onChanged: (value) =>
                                controller.validatePassword(value),
                            obscureText: isObsecure.value,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              fillColor: AppColors.secondaryBlack,
                              hintText: 'Enter your Password',

                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: AppColors.primaryGreen,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  isObsecure.value = !isObsecure.value;
                                },
                                icon: Icon(isObsecure.value
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                              ),
                              // IconButton(onPressed: () {},),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              errorText: controller.isPasswordValid.value
                                  ? null
                                  : "Please enter a valid password",
                            ),
                          ),
                        ),

                        // Password TextFormField
                        // HeadText(
                        //   text: 'Password',
                        //   textSize: 16,
                        //   textWeight: FontWeight.w600,
                        //   textColor: AppColors.secondaryBlack,
                        // ),
                        // Obx(
                        //   () => CustomTextField(
                        //       errorText: controller.isPasswordValid.value
                        //           ? null
                        //           : "Please enter a valid password ",
                        //       controller: controller.passwordController,
                        //       onChanged: controller.validatePassword,
                        //       isObsecre: isObsecure.value ? true : false,
                        //       suffixIcon: IconButton(
                        //           onPressed: () {
                        //             isObsecure.value = !isObsecure.value;
                        //           },
                        //           icon: Icon(!isObsecure.value
                        //               ? Icons.visibility
                        //               : Icons.visibility_off))),
                        // ),
                        const SizedBox(height: 12),
                        // Forgot Password?
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                              onPressed: () {
                               if (controller.emailController.text.isEmpty ||
                                    !controller.isEmailValid.value) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text('Please enter Email..!'),
                                    backgroundColor: Colors.red[400],
                                  ));
                                } else {
                                  Get.toNamed(Routes.forgotPassword,
                                      arguments: {
                                        'email':
                                            controller.emailController.text,
                                        'arg': 'Forgot'
                                      });
                                }
                              },
                              child: ParaText(
                                text: 'Forgot Password?',
                                textSize: 16,
                                textWeight: FontWeight.w500,
                                textColor: AppColors.primaryBlack,
                              )),
                        ),
                        const SizedBox(height: 24),
                        // Log In Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Obx(() {
                              return controller.isLoading.value
                                  ? const CupertinoActivityIndicator() // Show loading indicator
                                  : InkWellButton(
                                      text: 'Login',
                                      onPressed: () async {
                                        if (formKey.currentState!.validate() &&
                                            controller.emailController.text
                                                .isNotEmpty &&
                                            controller.passwordController.text
                                                .isNotEmpty) {
                                          controller.isLoading.value =
                                              true; // Set loading to true
                                          try {
                                            await controller.login();
                                          } catch (e) {
                                            Get.snackbar(
                                              'Error',
                                              'Login failed: $e',
                                              snackPosition:
                                                  SnackPosition.BOTTOM,
                                            );
                                          } finally {
                                            controller.isLoading.value =
                                                false; // Reset loading state
                                          }
                                        } else {
                                          Get.snackbar(
                                            'Invalid Input',
                                            'Please provide valid details in all fields.',
                                            snackPosition: SnackPosition.BOTTOM,
                                          );
                                        }
                                      },
                                    );
                            }),
                          ],
                        ),

                        const SizedBox(height: 24),
                        // Sign Up link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ParaText(
                              text: "Don't have an account?",
                              textSize: 18,
                              textWeight: FontWeight.w500,
                              textColor: AppColors.primaryBlack,
                            ),
                            TextButton(
                                onPressed: () {
                                  Get.toNamed(Routes.signup);
                                },
                                child: ParaText(
                                  text: 'SignUp',
                                  textSize: 18,
                                  textWeight: FontWeight.w700,
                                  textColor: AppColors.primaryGreen,
                                )),
                          ],
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
            )));
  }
}
