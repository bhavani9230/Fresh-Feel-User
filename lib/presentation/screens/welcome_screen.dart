import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/responsive.dart';

import '../../constants/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: Responsive.isDesktop(context) ||
                        Responsive.isDesktopLarge(context)
                    ? 200
                    : 20,
                vertical: Responsive.isMobile(context)
                    ? 20
                    : Responsive.isMobileLarge(context)
                        ? 90
                        : Responsive.isDesktop(context)
                            ? 100
                            : Responsive.isDesktopLarge(context)
                                ? 160
                                : 200),
            child: Container(
              child: Column(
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
                          'assets/images/Vector.svg',
                          width: 270,
                          height: 287,
                        ),
                      ],
                    ), // Replace with your image path
                  ),

                  const SizedBox(height: 40),
                  // Log in with Google button
                  SizedBox(
                    width: Responsive.isDesktopLarge(context) ||
                            Responsive.isDesktop(context)
                        ? 400
                        : 800,
                    child: ElevatedButton(
                      onPressed: () {
                        // Add your Google sign-in logic here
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/images/Frame 27.svg',
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          HeadText(
                            text: 'Continue with Google',
                            textColor: AppColors.background,
                            textSize: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Log in with Email button
                  SizedBox(
                    width: Responsive.isDesktopLarge(context) ||
                            Responsive.isDesktop(context)
                        ? 400
                        : 800,
                    child: ElevatedButton(
                      onPressed: () {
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
                                : 20),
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
                            Icons.email_outlined,
                            color: Colors.white,
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          HeadText(
                            text: 'Log In with Email',
                            textColor: AppColors.background,
                            textSize: 20,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  // Register link
                  GestureDetector(
                    onTap: () {
                      // Add register navigation logic here
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ParaText(
                          text: "Don't have an account? ",
                          textSize: 16,
                          textColor: AppColors.primaryBlack,
                          letterSpacing: -0.6,
                          // decoration: TextDecoration.underline,
                        ),
                        GestureDetector(
                          onTap: () {
                            // write register page navigqation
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
