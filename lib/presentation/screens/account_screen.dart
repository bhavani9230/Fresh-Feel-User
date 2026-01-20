import 'package:animated_rating_stars/animated_rating_stars.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/login_controller.dart';
import 'package:vavfoods/controllers/tickets_controller.dart';
import 'package:vavfoods/data/interfaces/api_interface.dart';
import 'package:vavfoods/data/interfaces/auth_interface.dart';
import 'package:vavfoods/data/repositories/firebase_auth_repo.dart';
import 'package:vavfoods/data/services/auth_services.dart';
import 'package:vavfoods/presentation/screens/maintab_screen.dart';
import 'package:vavfoods/presentation/screens/myaddress/my_addresses.dart';
import 'package:vavfoods/presentation/screens/profile/change_password.dart';
import 'package:vavfoods/presentation/screens/profile/edit_profile.dart';
import 'package:vavfoods/presentation/screens/profile_screen.dart';
import 'package:vavfoods/presentation/widgets/logout_alert_box.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/routes/routes.dart';

import '../../constants/app_colors.dart';
import '../../controllers/orders_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../data/models/order_model.dart';
import '../widgets/dotted_line.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final authRepo = Get.put(FirebaseAuthRepo(
      interfaces: Get.put<AuthInterface>(FirebaseAuthServices())));

  final ProfileController profileController = Get.find<ProfileController>();
  final LoginController loginController =
      Get.put(LoginController(firebaseAuthRepo: Get.find<FirebaseAuthRepo>()));
  final OrdersController ordersController = Get.find<OrdersController>();
  final TicketsController ticketsController = Get.find<TicketsController>();
  late final OrderModel order = Get.arguments as OrderModel;
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          // automaticallyImplyLeading: false,
          title: Center(
            child: HeadText(
              text: 'Profile',
              textColor: AppColors.primaryGreen,
              textSize: 20,
              textWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          backgroundColor: AppColors.background,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.0,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeadText(
                        text: profileController.name.value,
                        textSize: 30.0,
                        textWeight: FontWeight.w600,
                        textColor: AppColors.primaryBlack,
                      ),
                      SizedBox(
                        height: 6.0,
                      ),
                      SizedBox(
                        height: 6.0,
                      ),
                      ParaText(
                        text: profileController.email.value,
                        textSize: 14.0,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Divider(color: AppColors.primaryBlack),
                SizedBox(
                  height: 10,
                ),
                // Divider(),
                SectionHeader(title: 'Account'),
                Theme(
                  data: ThemeData().copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ListTile(
                    dense: true,
                    minTileHeight: 10,
                    title: HeadText(
                      text: 'Edit Profile',
                      textSize: 16.0,
                      textWeight: FontWeight.w700,
                    ),
                    trailing: Icon(
                      Icons.edit_outlined,
                      size: 20,
                    ),
                    onTap: () {
                      Get.toNamed(Routes.editprofile);
                    },
                  ),
                ),
                ListTile(
                  dense: true,
                  minTileHeight: 10,
                  title: const HeadText(
                    text: 'Change Password',
                    textSize: 16.0,
                    textWeight: FontWeight.w700,
                  ),
                  trailing: Icon(
                    Icons.lock_clock_outlined,
                    size: 18,
                  ),
                  onTap: () {
                    Get.toNamed(Routes.forgotPassword,
                        arguments: {'arg': 'Change'});
                  },
                ),
                SectionHeader(title: 'General'),
                Theme(
                  data: ThemeData().copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ListTile(
                    dense: true,
                    minTileHeight: 10,
                    title: HeadText(
                      text: 'Addresses',
                      textSize: 16.0,
                      textWeight: FontWeight.w700,
                    ),
                    trailing: Icon(
                      Icons.location_on_outlined,
                      size: 20,
                    ),
                    onTap: () {
                      Get.to(MyAddresses());
                    },
                  ),
                ),
                Theme(
                  data: ThemeData().copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ListTile(
                    dense: true,
                    minTileHeight: 10,
                    title: HeadText(
                      text: 'Favourites',
                      textSize: 16.0,
                      textWeight: FontWeight.w700,
                    ),
                    trailing: Icon(
                      Icons.favorite_border,
                      size: 20,
                    ),
                    onTap: () {
                      Get.off(() => MainTabScreen(
                            initialTab: 3,
                          ));
                    },
                  ),
                ),
                // Divider(),
                Theme(
                  data: ThemeData().copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ListTile(
                    dense: true,
                    minTileHeight: 10,
                    title: HeadText(
                      text: 'Orders',
                      textSize: 16.0,
                      textWeight: FontWeight.w700,
                    ),
                    trailing: Icon(
                      Icons.shopping_bag_outlined,
                      size: 20,
                    ),
                    onTap: () {
                      Get.toNamed(Routes.myOrders);
                    },
                  ),
                ),
                Theme(
                  data: ThemeData().copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ListTile(
                    dense: true,
                    minTileHeight: 10,
                    title: HeadText(
                      text: 'Help & Support',
                      textSize: 16.0,
                      textWeight: FontWeight.w700,
                    ),
                    trailing: Icon(
                      Icons.support_agent,
                      size: 20,
                    ),
                    onTap: () {
                      Get.toNamed(Routes.support);
                    },
                  ),
                ),
                 Theme(
                  data: ThemeData().copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ExpansionTile(
                    dense: true, // Compact tile
                    title: HeadText(
                      text: 'Tickets',
                      textSize: 16.0,
                      textWeight: FontWeight.w700,
                    ),
                    // leading: Icon(
                    //   Icons.help_outline,
                    //   size: 20,
                    // ),
                    trailing: Icon(
                      Icons.local_activity_outlined,
                      size: 20,
                    ),
                    children: [
                      Column(
                        children: [
                          ListTile(
                            dense: true, // Compact tile
                            // contentPadding: EdgeInsets.symmetric(vertical: 0.0),
                            title: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      ticketsController.getGeneralTickets();
                                      Get.toNamed(Routes.tickets);
                                    },
                                    child: HeadText(
                                      text: 'General Tickets',
                                      textSize: 14.0,
                                      textWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 14,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      ticketsController
                                          .fetchOrdersWithTickets();
                                      Get.toNamed(Routes.orderTickets);
                                    },
                                    child: HeadText(
                                      text: 'Order Tickets',
                                      textSize: 14.0,
                                      textWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // trailing: Icon(
                            //   Icons.local_activity_outlined,
                            //   size: 20,
                            // ),
                          ),
                        ],
                      ),],
            ), ),
                // Theme(
                //   data: ThemeData().copyWith(
                //     dividerColor: Colors.transparent,
                //   ),
                //   child: ListTile(
                //     dense: true,
                //     minTileHeight: 10,
                //     title: HeadText(
                //       text: 'Your Tickets',
                //       textSize: 15.0,
                //       textWeight: FontWeight.w600,
                //     ),
                //     trailing: Icon(
                //       Icons.front_hand_outlined,
                //       size: 16,
                //     ),
                //     onTap: () {
                //       Get.toNamed(Routes.tickets);
                //     },
                //   ),
                // ),
                // SectionHeader(title: 'App Settings'),
                // Divider(),
                ListTile(
                  dense: true,
                  title: HeadText(
                    text: 'Log out',
                    textWeight: FontWeight.w600,
                    textSize: 16.0,
                    textColor: AppColors.primaryBlack,
                  ),
                  trailing: Icon(Icons.logout),
                  onTap: () {
                    showLogoutDialog(context, profileController.logout);
                  },
                ),
              
         
        ]),
      ),
    )));
  }
}
