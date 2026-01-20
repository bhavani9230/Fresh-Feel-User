import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_colors.dart';
import '../../../controllers/login_controller.dart';
import '../../widgets/border_textfield.dart';
import '../../widgets/inkwell_button.dart';
import '../../widgets/mytext.dart';

class ChangePasswords extends StatefulWidget {
  const ChangePasswords({super.key});

  @override
  State<ChangePasswords> createState() => _ChangePasswordsState();
}

class _ChangePasswordsState extends State<ChangePasswords> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final LoginController loginController = Get.find<LoginController>();

  final bool _isOldPasswordObscure = true;
  final bool _isNewPasswordObscure = true;
  final bool _isConfirmPasswordObscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: HeadText(
          text: 'Change Password',
          textSize: 18,
          textWeight: FontWeight.w800,
          textColor: AppColors.primaryBlack,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios,
              color: AppColors.primaryBlack, size: 25),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 10.0),
                  BorderTextField(
                    hintText: 'Enter Email',
                    controller: loginController.forgotPasswordController,
                    textInputType: TextInputType.visiblePassword,
                    onChanged: loginController.validateEmail,
                  ),
                  const SizedBox(height: 20.0),
                  InkWellButton(
                    text: 'Send',
                    onPressed: () async {
                      if (loginController
                          .forgotPasswordController.text.isNotEmpty) {
                        await loginController.forgotPassword();
                      } else {
                        Get.snackbar(
                          'Invalid Input',
                          'Please provide valid details in all fields.',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    },
                  ),
                  /* const SizedBox(height: 20.0),
        
                  BorderTextField(
                    hintText: 'Set New Password',
                    controller: _newPasswordController,
                    isObscure: _isNewPasswordObscure,
                    textInputType: TextInputType.visiblePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isNewPasswordObscure ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isNewPasswordObscure = !_isNewPasswordObscure;
                        });
                      },
                    ),
                  ), */
                  /*  const SizedBox(height: 20.0),
        
                  BorderTextField(
                    hintText: 'Confirm Password',
                    controller: _confirmPasswordController,
                    isObscure: _isConfirmPasswordObscure,
                    textInputType: TextInputType.visiblePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordObscure ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordObscure = !_isConfirmPasswordObscure;
                        });
                      },
                    ),
                  ), */
                ],
              ),
              /*  Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWellButton(
                    text: 'Submit',
                    onPressed: () {
                      // Implement your submit logic here
                    },
                  ),
                ],
              ), */
            ],
          ),
        ),
      ),
    );
  }
}
