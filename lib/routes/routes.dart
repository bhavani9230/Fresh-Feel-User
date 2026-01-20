import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/bindings/product_binding.dart';
import 'package:vavfoods/presentation/screens/account_screen.dart';
import 'package:vavfoods/presentation/screens/all_address.dart';
import 'package:vavfoods/presentation/screens/auth/forgot_password_screen.dart';
import 'package:vavfoods/presentation/screens/auth/login_screen.dart';
import 'package:vavfoods/presentation/screens/auth/onboarding_screen.dart';
import 'package:vavfoods/presentation/screens/auth/signup_screen.dart';
import 'package:vavfoods/presentation/screens/auth/splash_screen.dart';
import 'package:vavfoods/presentation/screens/auth/welcome_screen.dart';
import 'package:vavfoods/presentation/screens/category_products_screen.dart';
import 'package:vavfoods/presentation/screens/explore_screen.dart';
import 'package:vavfoods/presentation/screens/favorurite_screen.dart';
import 'package:vavfoods/presentation/screens/homescreen.dart';
import 'package:vavfoods/presentation/screens/maintab_screen.dart';
import 'package:vavfoods/presentation/screens/cart/cart_screen.dart';
import 'package:vavfoods/presentation/screens/my_payment_card/mycard_screen.dart';
import 'package:vavfoods/presentation/screens/myaddress/my_addresses.dart';
import 'package:vavfoods/presentation/screens/order_conformation.dart';
import 'package:vavfoods/presentation/screens/productdetails_screen.dart';
import 'package:vavfoods/presentation/screens/products_screen.dart';
import 'package:vavfoods/presentation/screens/profile/edit_profile.dart';
import 'package:vavfoods/presentation/screens/profile_screen.dart';
import 'package:vavfoods/presentation/screens/search_screen.dart';
import 'package:vavfoods/presentation/screens/support/order_support_screen.dart';
import 'package:vavfoods/presentation/screens/support/order_ticket_screen.dart';
import 'package:vavfoods/presentation/screens/support/support_screen.dart';
import 'package:vavfoods/presentation/screens/support/ticket_conversation_screen.dart';
import 'package:vavfoods/presentation/screens/support/tickets_screen.dart';
import 'package:vavfoods/presentation/screens/add_address.dart';
import 'package:vavfoods/presentation/widgets/edit_address.dart';

import '../presentation/screens/order_details.dart';
import '../presentation/screens/my_payment_card/mycard_screen.dart';

import '../presentation/screens/profile/address.dart';
import '../presentation/screens/profile/change_password.dart';
import '../presentation/screens/user_orders.dart';
import '../presentation/screens/support/view_more_support.dart';

class Routes {
  static const String tab = '/tab';
  static const String splashscreen = '/splashscreen';
  static const String onboardscreen = '/onboardscreen';
  static const String welcomescreen = '/welcomescreen';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgotPassword';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String cart = '/cart';
  static const String favorite = '/favorite';
  static const String productdetails = '/productdetails';
  static const String profile = '/profile';
  static const String products = '/products';
  static const String categoryproducts = '/categoryproducts';
  static const String orderConfirmation = '/OrderConfirmationScreen';
  static const String changepassword = '/changepassword';
  static const String editprofile = '/editprofile';
  static const String mycard = '/my_payment_card';
  static const String myaddress = '/myaddress';
  static const String myOrders = '/MyOrders';
  static const String orderDetails = '/OrderDetails';
  static const String support = '/support';
  static const String viewMoreSupport = '/viewMoreSupport';
  static const String orderSupport = '/orderSupport';
  static const String tickets = '/your-tickets';
  static const String conversation = '/conversation';
  static const String addAddress = '/AddService_Location';
  static const String userAddress = '/UserAddress';
  static const String search = '/search';
  static const String editAddress = '/editAddress';
  static const String account = '/account';
    static const String orderTickets = '/orderTickets';

  static List<GetPage> getPages() {
    return [
      GetPage(name: tab, page: () => MainTabScreen()),
      GetPage(name: splashscreen, page: () => const SplashScreen()),
      GetPage(name: onboardscreen, page: () => OnboardingScreen()),
      GetPage(name: welcomescreen, page: () => WelcomeScreen()),
      GetPage(name: login, page: () => const LoginScreen()),
      GetPage(name: forgotPassword, page: () => const ForgotPasswordScreen()),
      GetPage(name: signup, page: () => const SignupPage()),
      GetPage(name: home, page: () => HomeScreen()),
      GetPage(name: explore, page: () => ExploreScreen()),
      GetPage(name: cart, page: () => const CartScreen()),
      GetPage(name: favorite, page: () => const FavoriteScreen()),
      GetPage(name: profile, page: () => const ProfileScreen()),
      GetPage(name: productdetails, page: () => const ProductdetailsScreen()),
      GetPage(name: products, page: () => const ProductsScreen()),
      GetPage(name: categoryproducts, page: () => const CategoryProducts()),
      GetPage(name: orderConfirmation, page: () => const OrderConfirmationScreen()),
      GetPage(name: changepassword, page: () => const ChangePasswords()),
      GetPage(name: mycard, page: () => const MycardScreen()),
      GetPage(name: myaddress, page: () => MyAddresses()),
      GetPage(name: myOrders, page: () => Orders()),
      GetPage(name: orderDetails, page: () => OrderDetails()),
      GetPage(name: support, page: () => SupportScreen()),
      GetPage(name: viewMoreSupport, page: () => ViewMoreSupport()),
      GetPage(name: orderSupport, page: () => OrderSupportScreen()),
      GetPage(name: tickets, page: () => TicketsScreen()),
      GetPage(name: conversation, page: () => const TicketConversationScreen()),
      GetPage(name: addAddress, page: () => const AddAddressScreen()),
      GetPage(name: userAddress, page: () => const UserAddress()),
      GetPage(name: search, page: () => SearchScreen()),
      GetPage(name: editprofile, page: () => EditAccountScreen()),
      GetPage(name: editAddress, page: () => const EditAddress()),
      GetPage(name: account, page: () => const AccountScreen()),
       GetPage(name: orderTickets, page: () => OrderTicketsScreen()),
    ];
  }
}
