/* import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:vavfoods/controllers/profile_controller.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/routes/routes.dart';
import '../../constants/app_colors.dart';
import '../../constants/responsive.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Obx(()=>
           Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.isMobile(context)
                  ? 24
                  : Responsive.isMobileLarge(context)
                      ? 36
                      : 60,
            ),
            child: SingleChildScrollView(
              child:
                 Column(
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
                            "assets/images/man.png",
                            // controller.profileUrl.value,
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
                              text: controller.name.value,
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
                           ParaText(
                              text: controller.email.value,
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
                                context, "assets/images/bag.svg", 'Orders', () {
                                  Get.toNamed(Routes.myOrders);
                                }),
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
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.12,
                            ),
                            Container(
                                width: MediaQuery.of(context).size.width * 1.0,
                                child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 24, horizontal: 30),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(36),
                                      ),
                                      backgroundColor: AppColors
                                          .primaryGreen, // Light background color
                                      // color: Colors.green, // Text color
                                    ),
                                    onPressed: () {
                                      controller.logout();


                                    },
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
        
      ),
    );
  }

  Widget optionItem(BuildContext context, String image, String text,
      void Function()? onPressed) {
    return ListTile(
      contentPadding: EdgeInsets.all(0),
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
        icon: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
 */

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../controllers/profile_controller.dart';
import '../../routes/routes.dart';
import '../widgets/mytext.dart';
import '../widgets/paraText.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = true;

  final ProfileController controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: HeadText(
          text: 'Profile',
          textColor: AppColors.primaryBlack,
          textSize: 20,
          textWeight: FontWeight.w700,
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 16.0),
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/profile.jpeg'),
            ),
            title: HeadText(
              text: controller.name.value,
              textSize: 18,
              textWeight: FontWeight.bold,
            ),
            subtitle: ParaText(
              text: controller.email.value,
              textSize: 16,
              textColor: AppColors.primaryBlack,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
          ),
          SectionHeader(title: 'Account'),
          ListTile(
            leading: Icon(
              Icons.person_outline,
              color: AppColors.primaryBlack,
              size: 30,
            ),
            title: const HeadText(
              text: 'Edit Profile',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.primaryBlack),
            onTap: () {
              Get.toNamed(Routes.editprofile);
            },
          ),
          ListTile(
            leading:
                Icon(Icons.vpn_key_outlined, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Change Password',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.primaryBlack),
            onTap: () {
              Get.toNamed(Routes.changepassword);
            },
          ),
          const SectionHeader(title: 'General'),
          ListTile(
            leading: Icon(Icons.shopping_bag_outlined,
                color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Orders',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.primaryBlack),
            onTap: () {
              Get.toNamed(Routes.myOrders);
            },
          ),
          ListTile(
            leading:
                Icon(Icons.favorite_outline, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Favorites',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.primaryBlack),
            onTap: () {
              Get.toNamed(Routes.favorite);
            },
          ),
          ListTile(
            leading:
                Icon(Icons.location_on_outlined, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'My Addresses',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.primaryBlack),
            onTap: () {
              Get.toNamed(Routes.myaddress);
            },
          ),
          ListTile(
            leading:
                Icon(Icons.credit_card_outlined, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'My Cards',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.primaryBlack),
            onTap: () {
              Get.toNamed(Routes.mycard);
            },
          ),
          const SectionHeader(title: 'App Settings'),
          ExpansionTile(
            leading:
                Icon(Icons.notifications_none, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Notifications',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            // ignore: sort_child_properties_last
            children: [
              ListTile(
                title: const HeadText(
                  text: 'Enable Notifications',
                  textSize: 16,
                  textWeight: FontWeight.bold,
                ),
                trailing: Switch(
                  value: notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      notificationsEnabled = value;
                    });
                  },
                  activeColor: Colors.green,
                ),
              ),
            ],
            tilePadding: const EdgeInsets.symmetric(
                horizontal:
                    16), // Optional: remove padding for a more compact look
            shape: const RoundedRectangleBorder(
              side: BorderSide(
                  color: Colors.transparent), // Remove top and bottom borders
            ),
          ),
          ListTile(
            leading:
                Icon(Icons.dark_mode_outlined, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Dark Mode',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            trailing: Switch(
              value: darkModeEnabled,
              onChanged: (value) {
                setState(() {
                  darkModeEnabled = value;
                });
              },
              activeColor: AppColors.TertiaryGreen,
            ),
          ),
          ListTile(
            leading: Icon(Icons.support_agent_rounded,
                color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Help/Support',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            onTap: () async {
              Get.toNamed(Routes.orderSupport);
            },
          ),
          ListTile(
            leading:
                Icon(Icons.front_hand_outlined, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Your Tickets',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            onTap: () async {
              Get.toNamed(Routes.tickets);
            },
          ),
          ListTile(
            leading: Icon(Icons.logout, color: AppColors.primaryBlack),
            title: const HeadText(
              text: 'Logout',
              textSize: 16,
              textWeight: FontWeight.bold,
            ),
            onTap: () async {
              await controller.logout();
            },
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: HeadText(
          text: title,
          textColor: AppColors.secondaryGreen,
          textSize: 16,
          textWeight: FontWeight.bold,
        ));
  }
}
