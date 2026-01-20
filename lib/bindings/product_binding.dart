import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/address_controller.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/controllers/login_controller.dart';
import 'package:vavfoods/controllers/orders_controller.dart';
import 'package:vavfoods/controllers/ratings_reviews_controller.dart';
import 'package:vavfoods/controllers/signup_controller.dart';
import 'package:vavfoods/controllers/support_controller.dart';
import 'package:vavfoods/controllers/ticket_conversation_controller.dart';
import 'package:vavfoods/controllers/tickets_controller.dart';
import 'package:vavfoods/controllers/wishlist_controller.dart';
import 'package:vavfoods/data/interfaces/auth_interface.dart';
import 'package:vavfoods/data/interfaces/order_interfaces.dart';
import 'package:vavfoods/data/repositories/firebase_auth_repo.dart';
import 'package:vavfoods/data/repositories/orders_repository.dart';
import 'package:vavfoods/data/services/auth_services.dart';
import 'package:vavfoods/controllers/profile_controller.dart';
import 'package:vavfoods/data/services/order_services.dart';
import 'package:vavfoods/notifications/notification_controller.dart';
import '../app_life_cycles/app_life_cycle_handler.dart';
import '../controllers/explore_controller.dart';
import '../controllers/home_controller.dart';
import '../data/repositories/product_repository.dart';
import '../data/interfaces/api_interface.dart';
import '../data/services/firebase_services.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    //notification controller
    Get.put(NotificationController());
    //auth
    Get.put<AuthInterface>(FirebaseAuthServices());
    Get.put<ApiInterface>(FirebaseService());

    Get.put<FirebaseAuthRepo>(
        FirebaseAuthRepo(interfaces: Get.find<AuthInterface>()));
    Get.put<ProductRepository>(
        ProductRepository(apiInterface: Get.find<ApiInterface>()));

    Get.put(CartControllerForCartScreen(
        productRepository: Get.find<ProductRepository>()));

    Get.put(ExploreCardController(
        productRepository: Get.find<ProductRepository>()));
    WidgetsBinding.instance.addObserver(AppLifecycleHandler());

    Get.put<WishlistController>(
        WishlistController(productRepository: Get.find<ProductRepository>()));

    Get.put<SignupController>(
        SignupController(firebaseAuthRepo: Get.find<FirebaseAuthRepo>()));
    Get.put<LoginController>(
        LoginController(firebaseAuthRepo: Get.find<FirebaseAuthRepo>()));

    Get.put<ProductController>(ProductController(repository: Get.find()));
    Get.put<RatingsAndReviewsController>(
        RatingsAndReviewsController(repository: Get.find()));

    //profile binding
    Get.put(ProfileController(firebaseAuthRepo: Get.find<FirebaseAuthRepo>()));

    //Cartcontroller binding
    Get.put(CartController(productRepository: Get.find<ProductRepository>()));

    //Explorer
    Get.put<ExploreController>(
        ExploreController(repository: Get.find<ProductRepository>()));

    Get.put<OrderInterfaces>(OrderServices());

    Get.put<OrdersRepository>(
        OrdersRepository(interfaces: Get.find<OrderInterfaces>()));

    Get.put(AddLocationController(
        productRepository: Get.find<ProductRepository>(),
        authrepo: Get.find<FirebaseAuthRepo>(),
        cartController: Get.find<CartController>()));

    Get.put(
      OrdersController(
          ordersRepository: Get.find<OrdersRepository>(),
          productRepository: Get.find<ProductRepository>(),
          cartController: Get.find<CartController>(),
          userProfile: Get.find<ProfileController>(),
          addressController: Get.find<AddLocationController>(),
          exploreCardController: Get.find<ExploreCardController>(),
          cartControllerForCartScreen: Get.find<CartControllerForCartScreen>()),
    );

    Get.put<TicketsController>(
        TicketsController(productRepository: Get.find<ProductRepository>()));
    Get.put<TicketConversationController>(TicketConversationController(
        productRepository: Get.find<ProductRepository>()));
    Get.put<SupportController>(
        SupportController(productRepository: Get.find()));
  }
}
