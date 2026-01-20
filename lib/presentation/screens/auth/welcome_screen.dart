import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/login_controller.dart';
import 'package:vavfoods/data/interfaces/auth_interface.dart';
import 'package:vavfoods/data/repositories/firebase_auth_repo.dart';
import 'package:vavfoods/data/services/auth_services.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/constants/responsive.dart';
import 'package:vavfoods/routes/routes.dart';

class WelcomeScreen extends StatelessWidget {
  final LoginController loginController = Get.find<LoginController>();

   WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: Responsive.isDesktop(context) ||
                        Responsive.isDesktopLarge(context)
                    ? 100
                    : 25),
            child: Container(
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Placeholder for the image (adjust size as needed)
                  Align(
                    alignment: Alignment.topLeft,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 60,
                        ),
                        HeadText(
                          text: 'Welcome!',
                          textSize: 28,
                          textWeight: FontWeight.w600,
                          textColor: AppColors.primaryBlack,
                          letterSpacing: -0.6,
                        ),
                        ParaText(
                          text: "Let's get you started.",
                          textSize: 16,
                          textColor: AppColors.secondaryBlack,
                        ),
                      ],
                    ),
                  ),

                  Container(
                    child: Column(
                      children: [
                        const SizedBox(
                          width: 80,
                        ),
                        SvgPicture.asset(
                          'assets/images/welcome.svg',
                          width: 270,
                          height: 287,
                        ),
                      ],
                    ), // Replace with your image path
                  ),

                  const SizedBox(height: 40),
                  // Log in with Google button
                  ElevatedButton(
                    onPressed: () async {
                      await loginController.loginWithGoogle();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          AppColors.primaryGreen, // Background color
                      padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 80
                              : 20),
                      textStyle: const TextStyle(fontSize: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            36.0), // Add your desired radius here
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 21.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon(Icons.g_mobiledata_rounded,
                          //     color: AppColors.background, size: 20),
                          SvgPicture.asset(
                            'assets/images/google.svg',
                            width: 20,
                          ),
                          const SizedBox(
                            width: 13.0,
                          ),
                          HeadText(
                            text: 'Continue with Google',
                            textColor: AppColors.background,
                            textSize: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Log in with Email button
                  ElevatedButton(
                    onPressed: () {
                      Get.lazyPut<AuthInterface>(() => FirebaseAuthServices());
                      Get.lazyPut<FirebaseAuthRepo>(() => FirebaseAuthRepo(
                          interfaces: Get.find<AuthInterface>()));
                      Get.lazyPut<LoginController>(() => LoginController(
                          firebaseAuthRepo: Get.find<FirebaseAuthRepo>()));
                      Get.toNamed(Routes.login);
                      // Add your email login logic here
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          AppColors.primaryGreen, // Background color
                      padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 80
                              : 50),
                      textStyle: const TextStyle(fontSize: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            36.0), // Add your desired radius here
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.email_sharp,
                          color: Colors.white,
                          size: 25,
                        ),
                        SizedBox(
                          width: 13,
                        ),
                        HeadText(
                          text: 'Log In with Email',
                          textColor: AppColors.background,
                          textSize: 18,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  // Register link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ParaText(
                        text: "Don't have an account ? ",
                        textSize: 16,
                        textColor: AppColors.primaryBlack,
                        letterSpacing: -0.6,
                        // decoration: TextDecoration.underline,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      GestureDetector(
                        onTap: () {
                          // write register page navigqation
                          Get.toNamed(Routes.signup);
                        },
                        child: ParaText(
                          text: "Register",
                          textSize: 16,
                          textColor: AppColors.primaryGreen,
                          textWeight: FontWeight.w600,
                          letterSpacing: -0.6,
                          // decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
