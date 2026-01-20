import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vavfoods/presentation/screens/account_screen.dart';
import 'package:vavfoods/presentation/screens/welcome_screen.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';

import '../../constants/app_colors.dart';
import '../widgets/responsive.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: true,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context)
                ? 24
                : Responsive.isMobileLarge(context)
                    ? 36
                    : 60,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // User Profile Section
                SizedBox(
                  height: Responsive.isDesktop(context)
                      ? 25
                      : Responsive.isDesktopLarge(context)
                          ? 30
                          : Responsive.isTablet(context)
                              ? 140
                              : Responsive.isMobileLarge(context)
                                  ? 120
                                  : 18,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/images/download.jpg",
                        fit: BoxFit.cover,
                        height: Responsive.isMobile(context)
                            ? 60
                            : Responsive.isMobileLarge(context)
                                ? 80
                                : Responsive.isTablet(context)
                                    ? 100
                                    : Responsive.isDesktop(context)
                                        ? 120
                                        : 140,
                        width: Responsive.isMobile(context)
                            ? 60
                            : Responsive.isMobileLarge(context)
                                ? 80
                                : Responsive.isTablet(context)
                                    ? 100
                                    : Responsive.isDesktop(context)
                                        ? 120
                                        : 140,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeadText(
                          text: 'John Doe',
                          textWeight: FontWeight.w700,
                          textSize: Responsive.isDesktop(context)
                              ? 35.0
                              : Responsive.isDesktopLarge(context)
                                  ? 40.0
                                  : Responsive.isTablet(context)
                                      ? 30.0
                                      : Responsive.isMobileLarge(context)
                                          ? 25.0
                                          : 20.16,
                          textHeight: 18.0,
                          letterSpacing: -0.5,
                        ),
                        const ParaText(
                          text: 'lmshuvo97@gmail.com',
                          textWeight: FontWeight.w400,
                          textSize: 16.8,
                          textHeight: 18.0,
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit_outlined,
                            color: AppColors.primaryGreen)),
                    // SizedBox(
                    //   width: 28,
                    // )
                  ],
                ),
                SizedBox(
                  height: Responsive.isDesktop(context)
                      ? 25
                      : Responsive.isDesktopLarge(context)
                          ? 30
                          : Responsive.isTablet(context)
                              ? 60
                              : 15,
                ),

                // List of Options
                Column(
                  children: [
                    Column(
                      // child: ListView(
                      children: [
                        optionItem(
                            context, "assets/images/bag.svg", 'Orders', () {}),

                        SizedBox(
                          height: Responsive.isDesktop(context)
                              ? 25
                              : Responsive.isDesktopLarge(context)
                                  ? 30
                                  : Responsive.isTablet(context)
                                      ? 60
                                      : 15,
                        ),
                        optionItem(context, "assets/images/location.svg",
                            'Delivery Address', () {}),

                        SizedBox(
                          height: Responsive.isDesktop(context)
                              ? 25
                              : Responsive.isDesktopLarge(context)
                                  ? 30
                                  : Responsive.isTablet(context)
                                      ? 60
                                      : 15,
                        ),
                        optionItem(context, "assets/images/payment.svg",
                            'Payment Methods', () {}),

                        SizedBox(
                          height: Responsive.isDesktop(context)
                              ? 25
                              : Responsive.isDesktopLarge(context)
                                  ? 30
                                  : Responsive.isTablet(context)
                                      ? 60
                                      : 15,
                        ),
                        optionItem(context, "assets/images/profile.svg",
                            'Profile', () {}),

                        SizedBox(
                          height: Responsive.isDesktop(context)
                              ? 25
                              : Responsive.isDesktopLarge(context)
                                  ? 30
                                  : Responsive.isTablet(context)
                                      ? 60
                                      : 15,
                        ),
                        optionItem(
                            context, "assets/images/help.svg", 'Help', () {}),

                        SizedBox(
                          height: Responsive.isDesktop(context)
                              ? 25
                              : Responsive.isDesktopLarge(context)
                                  ? 30
                                  : Responsive.isTablet(context)
                                      ? 60
                                      : 15,
                        ),
                        optionItem(
                            context, "assets/images/about.svg", 'About', () {}),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.start,
                        //   children: [
                        //     Icon(
                        //       Icons.location_on,
                        //       color: AppColors.primarygreen,
                        //     ),
                        //     SizedBox(width: 18.0),
                        //     HeadText(
                        //         text: 'Delivery Address',
                        //         textWeight: FontWeight.w600,
                        //         textSize: 18,
                        //         textHeight: 22.5,
                        //         letterSpacing: -0.6),
                        //     Spacer(),
                        //     IconButton(
                        //       onPressed: () {},
                        //       icon: Icon(Icons.arrow_forward_ios),
                        //     ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 15.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.start,
                        //   children: [
                        //     SvgPicture.asset("assets/images/payment.svg",
                        //         color: AppColors.primarygreen),
                        //     SizedBox(width: 18.0),
                        //     HeadText(
                        //         text: 'Payment Methods',
                        //         textWeight: FontWeight.w600,
                        //         textSize: 18,
                        //         textHeight: 22.5,
                        //         letterSpacing: -0.6),
                        //     Spacer(),
                        //     IconButton(
                        //       onPressed: () {},
                        //       icon: Icon(Icons.arrow_forward_ios),
                        //     ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 15.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.start,
                        //   children: [
                        //     Icon(
                        //       Icons.person,
                        //       color: AppColors.primarygreen,
                        //     ),
                        //     SizedBox(width: 18.0),
                        //     HeadText(
                        //         text: 'Profile',
                        //         textWeight: FontWeight.w600,
                        //         textSize: 18,
                        //         textHeight: 22.5,
                        //         letterSpacing: -0.6),
                        //     Spacer(),
                        //     IconButton(
                        //         onPressed: () {}, icon: Icon(Icons.shopping_bag)
                        //         // Icon(Icons.arrow_forward_ios),
                        //         ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 15.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.start,
                        //   children: [
                        //     Icon(
                        //       Icons.help,
                        //       color: AppColors.primarygreen,
                        //     ),
                        //     SizedBox(width: 18.0),
                        //     HeadText(
                        //         text: 'Help',
                        //         textWeight: FontWeight.w600,
                        //         textSize: 18,
                        //         textHeight: 22.5,
                        //         letterSpacing: -0.6),
                        //     Spacer(),
                        //     IconButton(
                        //       onPressed: () {},
                        //       icon: Icon(Icons.arrow_forward_ios),
                        //     ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 15.0,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.start,
                        //   children: [
                        //     Icon(
                        //       Icons.info,
                        //       color: AppColors.primarygreen,
                        //     ),
                        //     SizedBox(width: 18.0),
                        //     HeadText(
                        //         text: 'About',
                        //         textWeight: FontWeight.w600,
                        //         textSize: 18,
                        //         textHeight: 22.5,
                        //         letterSpacing: -0.6),
                        //     Spacer(),
                        //     IconButton(
                        //       onPressed: () {},
                        //       icon: Icon(Icons.arrow_forward_ios),
                        //     ),
                        //   ],
                        // ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.12,
                        ),
                        SizedBox(
                            width: MediaQuery.of(context).size.width * 1.0,
                            child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 24, horizontal: 30),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(36),
                                  ),
                                  backgroundColor: AppColors
                                      .secondaryGreen, // Light background color
                                  // color: Colors.green, // Text color
                                ),
                                onPressed: () {},
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.logout,
                                      color: AppColors.background,
                                    ),
                                    SizedBox(
                                        width: Responsive.isDesktop(context) ||
                                                Responsive.isDesktopLarge(
                                                    context)
                                            ? MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.44
                                            : Responsive.isTablet(context)
                                                ? MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.38
                                                : MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.2),
                                    Center(
                                      widthFactor: Responsive.isMobile(context)
                                          ? 1.0
                                          : Responsive.isMobileLarge(context)
                                              ? 2
                                              : Responsive.isTablet(context)
                                                  ? 0
                                                  : Responsive.isDesktop(
                                                          context)
                                                      ? 0
                                                      : 0,
                                      child: HeadText(
                                        text: 'Log Out',
                                        textColor: AppColors.background,
                                        textWeight: FontWeight.w700,
                                        textSize: Responsive.isDesktop(context)
                                            ? 35.0
                                            : Responsive.isDesktopLarge(context)
                                                ? 40.0
                                                : Responsive.isTablet(context)
                                                    ? 30.0
                                                    : Responsive.isMobileLarge(
                                                            context)
                                                        ? 25.0
                                                        : 20.16,
                                        textHeight: 18,
                                        textAlign: TextAlign.center,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ],
                                )))
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget optionItem(BuildContext context, String image, String text,
      void Function()? onPressed) {
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      leading: SvgPicture.asset(image, color: AppColors.primaryGreen),
      title: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: HeadText(
            text: text,
            textWeight: FontWeight.w600,
            textSize: Responsive.isDesktop(context)
                ? 35.0
                : Responsive.isDesktopLarge(context)
                    ? 40.0
                    : Responsive.isTablet(context)
                        ? 30.0
                        : Responsive.isMobileLarge(context)
                            ? 25.0
                            : 20.16,
            textHeight: 22.5,
            letterSpacing: -0.6),
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: const Icon(Icons.arrow_forward_ios),
      ),
    );

    //   Row(
    //   mainAxisAlignment: MainAxisAlignment.start,
    //   children: [
    //     SvgPicture.asset("assets/images/bag.svg",
    //         color: AppColors.primarygreen),
    //     SizedBox(width: 18.0),
    //     HeadText(
    //         text: 'Orders',
    //         textWeight: FontWeight.w600,
    //         textSize: 18,
    //         textHeight: 22.5,
    //         letterSpacing: -0.6),
    //     Spacer(),
    //     IconButton(
    //       onPressed: () {},
    //       icon: Icon(Icons.arrow_forward_ios),
    //     ),
    //   ],
    // );
  }
}
