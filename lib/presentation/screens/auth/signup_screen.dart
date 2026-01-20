import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/signup_controller.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/textfield.dart';
import 'package:vavfoods/routes/routes.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final SignupController controller = Get.find<SignupController>();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Clear the text fields when the page is re-entered
    controller.nameController.clear();
    controller.emailController.clear();
    controller.passwordController.clear();
    controller.confirmPasswordController.clear();

    // Delay the resetting of the validation state until after the first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.isNameValid.value = true;
      controller.isEmailValid.value = true;
      controller.isPasswordValid.value = true;
      controller.isConfirmPasswordValid.value = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Obx(
          () => Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 100), // To push the content down
                      // Title "Register"
                      const HeadText(
                        text: 'SignUp',
                        textSize: 26,
                        textWeight: FontWeight.w600,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      // Subtitle
                      const ParaText(
                        text: 'Enter your details to continue',
                        textSize: 16,
                        textWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 32),
                      // Name TextFormField
                      // HeadText(
                      //   text: 'Name',
                      //   textSize: 16,
                      //   textWeight: FontWeight.w600,
                      //   textColor: AppColors.secondaryBlack,
                      // ),
                      // CustomTextField(
                      //   onChanged: controller.validateName,
                      //   errorText: controller.isNameValid.value
                      //       ? null
                      //       : "Please enter your name",
                      //   controller: controller.nameController,
                      //   labelText: const HeadText(text: "Name"),
                      //   validator: (value) {
                      //     return controller.isNameValid.value
                      //         ? null
                      //         : "Name must be 2-20 char";
                      //   },
                      // ),
                      Theme(
                        data: Theme.of(context).copyWith(
                          inputDecorationTheme: InputDecorationTheme(
                            labelStyle:
                                TextStyle(color: AppColors.primaryGreen),
                            hintStyle: TextStyle(color: AppColors.primaryBlack),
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
                          controller: controller.nameController,
                          onChanged: (value) {
                            controller
                                .validateName(value); // Trigger validation
                          },
                          decoration: InputDecoration(
                            labelText: 'Name',
                            hintText: 'Enter your Name', // Corrected hint text
                            prefixIcon: Icon(
                              Icons.person,
                              color: AppColors.primaryGreen,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            errorText: controller.isNameValid.value
                                ? null
                                : "Name must be 2-20 characters", // Dynamically show error
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                      // Email TextFormField
                      // HeadText(
                      //   text: 'Email',
                      //   textSize: 16,
                      //   textWeight: FontWeight.w600,
                      //   textColor: AppColors.secondaryBlack,
                      // ),
                      // CustomTextField(
                      //   onChanged: controller.validateEmail,
                      //   errorText: controller.isEmailValid.value
                      //       ? null
                      //       : "Please enter your Email",
                      //   controller: controller.emailController,
                      //   labelText: const HeadText(text: "Email"),
                      //   validator: (value) {
                      //     return controller.isEmailValid.value
                      //         ? null
                      //         : "Please enter a valid email";
                      //   },
                      // ),
                      Theme(
                        data: Theme.of(context).copyWith(
                          inputDecorationTheme: InputDecorationTheme(
                            labelStyle:
                                TextStyle(color: AppColors.primaryGreen),
                            hintStyle: TextStyle(color: AppColors.primaryBlack),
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
                            controller
                                .validateEmail(value); // Trigger validation
                          },
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'Enter your Email', // Corrected hint text
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: AppColors.primaryGreen,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            errorText: controller.isEmailValid.value
                                ? null
                                : "please enter a valid email", // Dynamically show error
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                      //    Password TextFormField
                      // HeadText(
                      //   text: 'Password',
                      //   textSize: 16,
                      //   textWeight: FontWeight.w600,
                      //   textColor: AppColors.secondaryBlack,
                      // ),
                      // CustomTextField(
                      //   isObsecre: controller.obscureText.value,
                      //   controller: controller.passwordController,
                      //   labelText: const HeadText(text: "Password"),
                      //   onChanged: controller.validatePassword,
                      //   validator: (value) {
                      //     return controller.isPasswordValid.value
                      //         ? null
                      //         : "Password must 1 capital,lowercase,special char,num,must 8 chars.";
                      //   },
                      //   errorText: controller.isPasswordValid.value
                      //       ? null
                      //       : "Password must 1 capital,lowercase,special char,num,must 8 chars.",
                      //   suffixIcon: IconButton(
                      //     onPressed: controller.togglePasswordVisibility,
                      //     icon: Icon(
                      //       controller.obscureText.value
                      //           ? Icons.visibility_off
                      //           : Icons.visibility,
                      //     ),
                      //   ),
                      // ),
                      Obx(
                        () => Theme(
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
                            onChanged: (value) => controller
                                .validatePassword(value), // Validate password
                            obscureText: controller.obscureText
                                .value, // Use the controller variable
                            decoration: InputDecoration(
                                labelText: 'Password',
                                hintText: 'Enter your Password',
                                prefixIcon: Icon(
                                  Icons.lock_outline,
                                  color: AppColors.primaryGreen,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    controller.obscureText.value = !controller
                                        .obscureText.value; // Toggle visibility
                                  },
                                  icon: Icon(
                                    controller.obscureText.value
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                errorText: controller.isPasswordValid.value
                                    ? null
                                    : "Password must contain 1 capital,lowercase,special char,num,must 8 chars."),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                      // HeadText(
                      //   text: 'Confirm Password',
                      //   textSize: 16,
                      //   textWeight: FontWeight.w600,
                      //   textColor: AppColors.secondaryBlack,
                      // ),
                      Obx(
                        () => Theme(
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
                            controller: controller.confirmPasswordController,
                            obscureText: controller.obscureTextConfirmPassword
                                .value, // Obscure text handling
                            onChanged: (value) {
                              controller
                                  .validateConfirmPassword(); // Trigger validation logic
                            },
                            decoration: InputDecoration(
                              labelText: "Confirm Password",
                              hintText:
                                  "ReEnter your password", // Optional placeholder text
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: AppColors.primaryGreen,
                              ), // Optional prefix icon
                              suffixIcon: IconButton(
                                onPressed: controller
                                    .toggleConfirmPasswordVisibility, // Toggle visibility
                                icon: Icon(
                                  controller.obscureTextConfirmPassword.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              errorText: controller.isConfirmPasswordValid.value
                                  ? null
                                  : "Confirm password should match the above password.", // Dynamic error text
                            ),
                            validator: (value) {
                              return controller.isConfirmPasswordValid.value
                                  ? null
                                  : "Confirm password should match the above password."; // Additional validator
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      // Forgot Password?
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Obx(
                                () => Checkbox(
                                  activeColor: AppColors.primaryGreen,
                                  value: controller.isTermsAccepted.value,
                                  onChanged: (bool? value) {
                                    if (value != null) {
                                      controller.isTermsAccepted.value = value;
                                    }
                                  },
                                ),
                              ),
                              SizedBox(width: 5),
                              Expanded(
                                // To handle text wrapping properly
                                child: RichText(
                                  text: TextSpan(
                                    text: 'By continuing you agree to our ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors
                                          .black, // Replace with your default text color
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Terms of Service',
                                        style: TextStyle(
                                            color: AppColors.primaryGreen,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500
                                            // decoration: TextDecoration
                                            //     .underline, // Optional: Add underline for hyperlink effect
                                            ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // Add your navigation logic here for Terms of Service
                                            // Get.to(
                                            //() => TermsOfServiceScreen());
                                          },
                                      ),
                                      TextSpan(
                                        text: ' and ',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: Colors
                                              .black, // Replace with your default text color
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: TextStyle(
                                          color: AppColors.primaryGreen,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16,
                                          // decoration: TextDecoration
                                          //     .underline, // Optional: Add underline for hyperlink effect
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // Navigate to Privacy Policy Screen using GetX
                                            //  Get.to(() => PrivacyPolicyScreen());
                                          },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )),
                      const SizedBox(height: 30),
                      // Log In Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Obx(() {
                            return controller.isLoading.value
                                ? const CupertinoActivityIndicator()
                                : InkWellButton(
                                    text: 'Sign Up',
                                    onPressed: () async {
                                      if (!controller.isTermsAccepted.value) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Please accept our terms and policy to proceed'),
                                          ),
                                        );
                                        return;
                                      }
                                      if (formKey.currentState!.validate() &&
                                          controller.nameController.text !=
                                              "" &&
                                          controller.emailController.text !=
                                              "" &&
                                          controller.passwordController.text !=
                                              "" &&
                                          controller.confirmPasswordController
                                                  .text !=
                                              "" &&
                                          controller.isTermsAccepted.value &&
                                          controller.passwordController.text ==
                                              controller
                                                  .confirmPasswordController
                                                  .text) {
                                        await controller.signup();
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                         const  SnackBar(
                                            content: Text(
                                                'Please Provide valid details in all fields'),
                                          ),
                                        );
                                        // Get.snackbar(
                                        //   'Invalid Input',
                                        //   'Please provide valid details in all fields.',
                                        //   snackPosition: SnackPosition.BOTTOM,
                                        // );
                                      }
                                      // controller.submitForm();
                                    });
                          }),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Sign Up link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ParaText(
                            text: 'Already have an account?',
                            textSize: 18,
                            textWeight: FontWeight.w500,
                            textColor: AppColors.primaryBlack,
                          ),
                          TextButton(
                            onPressed: () {
                              Get.toNamed(Routes.login);
                            },
                            child: ParaText(
                              text: 'Login',
                              textSize: 18,
                              textWeight: FontWeight.w700,
                              textColor: AppColors.primaryGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
