import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/controllers/profile_controller.dart';
import 'package:vavfoods/controllers/wishlist_controller.dart';
import 'package:vavfoods/notifications/notification_controller.dart';
import 'package:vavfoods/presentation/widgets/product_card.dart';
import '../../constants/app_colors.dart';
import '../../constants/responsive.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/home_controller.dart';
import '../../routes/routes.dart';
import '../widgets/category_card.dart';
import '../widgets/mytext.dart';
import '../widgets/rounded_textfield.dart';
import '../widgets/section_view.dart';
import 'maintab_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   final NotificationController notificationController =
  //       Get.find<NotificationController>();
  //   notificationController.sendFCMMessage(
  //       "eeYJlOV5TdO1RHtb57VdVt:APA91bHhdp71P2ODq7vdraDJmRcRtojObqlp3Fx-40BZru2vPl8Mhr6ZfgsPrHqU2-1mdVdAvJOVSSnwzTsK4AHf4hQvF1QwhPsvU3Tb0rsIqSED9uj9GQA",
  //       "title",
  //       "content");
  // }

  static final List<String> carouselImages = [
    'https://static.vecteezy.com/system/resources/previews/001/381/216/non_2x/special-offer-sale-banner-with-megaphone-free-vector.jpg',
    'https://static.vecteezy.com/system/resources/previews/000/177/648/original/colorful-limited-time-sale-offer-discount-deal-banner-vector.jpg',
    'https://static.vecteezy.com/system/resources/previews/000/676/564/original/offer-sale-abstract-background-with-bold.jpg',
    'https://th.bing.com/th/id/OIP.z0Y_jVgwzp8eHL9G3SqeWAAAAA?w=474&h=222&rs=1&pid=ImgDetMain'
  ];
  static final List<String> testimonialsImages = [
    "https://t3.ftcdn.net/jpg/08/48/55/20/240_F_848552071_XYjZeMpiGqyem3s5vHNnDnXpiRImFqW7.jpg",
    "https://t3.ftcdn.net/jpg/08/54/71/10/240_F_854711025_Xur724by2KKnWewZ3hZ8q83HnnfKsjBx.jpg",
    "https://img.freepik.com/free-vector/brush-sale-sticker-black-watercolor-shopping-image-with-blank-design-space-vector_53876-154137.jpg?ga=GA1.1.722384650.1729503416&semt=ais_hybrid",
    "https://img.freepik.com/free-photo/front-view-young-male-holding-writing-yellow-background_140725-103839.jpg?ga=GA1.1.722384650.1729503416&semt=ais_hybrid",
    "https://img.freepik.com/free-psd/logo-template-november-offers-discounts-retail-brazil-ofertas-de-novembro_314999-3464.jpg?ga=GA1.1.722384650.1729503416&semt=ais_hybrid",
    "https://img.freepik.com/free-vector/2x1-promotion-banner_23-2148711437.jpg?ga=GA1.1.722384650.1729503416&semt=ais_hybrid",
  ];
  final ProductController productController = Get.find<ProductController>();
  // final cartController = Get.put(CartController(productRepository: Get.put(ProductRepository(apiInterface: Get.put<ApiInterface>(FirebaseService())))));

  final profileController = Get.find<ProfileController>();
  final cartController = Get.find<CartController>();
  final wishlistController = Get.find<WishlistController>();
  final exploreCardController = Get.find<ExploreCardController>();

  bool isSetState = false;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isSetState) {
        profileController.fetchUserDetails();
        wishlistController.fetchWishlist();
        isSetState = true;
      }
    });

    final screenSize = MediaQuery.of(context).size;
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Icon(
                                Icons.location_on,
                                color: AppColors.TertiaryGreen,
                                size: 32,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed(Routes.myaddress);
                                },
                                child: Row(
                                  children: [
                                    if (productController
                                            .selectedLocation.value !=
                                        "We currently do not provide services at your location. We will update it soon.")
                                      HeadText(
                                        text: 'Delivery to Address',
                                        textSize: 16,
                                        textWeight: FontWeight.w800,
                                        textColor: AppColors.primaryBlack,
                                      ),
                                    if (productController
                                            .selectedLocation.value !=
                                        "We currently do not provide services at your location. We will update it soon.")
                                      IconButton(
                                        onPressed: () {
                                          Get.toNamed(Routes.myaddress);
                                        },
                                        icon: const Icon(
                                          Icons.keyboard_arrow_down,
                                          // size: 10,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Obx(() {
                                return SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.6,
                                  child: HeadText(
                                    isTextOverflow: false,
                                    text: productController
                                        .selectedLocation.value,
                                    textSize: 14,
                                    textWeight: FontWeight.w400,
                                    textColor: productController
                                                .selectedLocation.value ==
                                            "We currently do not provide services at your location. We will update it soon."
                                        ? Colors.red
                                        : AppColors.primaryBlack,
                                    maxLines: 10,
                                  ),
                                );
                              }),
                              // SizedBox(
                              //   width: MediaQuery.of(context).size.width * 0.6,
                              //   child: HeadText(
                              //     isTextOverflow: false,
                              //     text:
                              //         productController.selectedLocation.value,
                              //     textSize: 14,
                              //     textWeight: FontWeight.w400,
                              //     textColor: AppColors.primaryBlack,
                              //     maxLines: 10,
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {
                          Get.to(() => MainTabScreen(
                                initialTab: 4,
                              ));
                          // if (MainTabScreen.mainTabKey.currentState != null) {
                          //   MainTabScreen.mainTabKey.currentState?.switchToTab(4);
                          // } else {
                          //   Get.offAll(() => MainTabScreen());
                          //   WidgetsBinding.instance.addPostFrameCallback((_) {
                          //     MainTabScreen.mainTabKey.currentState?.switchToTab(4);
                          //   });
                          // }
                        },
                        icon: const Icon(
                          Icons.account_circle,
                          size: 45,
                          color: Colors.black54,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 60
                              : Responsive.isMobile(context) ||
                                      Responsive.isMobileLarge(context)
                                  ? 52
                                  : Responsive.isTablet(context)
                                      ? 56
                                      : 60,
                          width: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? screenSize.width * 0.5
                              : Responsive.isMobile(context) ||
                                      Responsive.isMobileLarge(context)
                                  ? screenSize.width * 0.9
                                  : Responsive.isTablet(context)
                                      ? screenSize.width * 0.7
                                      : screenSize.width,
                          child: RoundedTextField(
                            readOnly: true,
                            controller: productController.searchController,
                            hintText: "Search for Products",
                            prefixIcon: Icons.search,
                            onTap: () {
                              Get.toNamed(Routes.search);
                            },
                            /* onChanged: (value) {
                            productController.updateSearchResults(value);
                            productController.isOverlayVisible.value =
                                value.isNotEmpty;
                          }, */
                          ),
                        ),
                      ),
                    ],
                  ),
                  /*   const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HeadText(
                            isTextOverflow: false,
                            text: 'We will be back shortly',
                            textSize: 20,
                            textColor: AppColors.primaryBlack,
                            textWeight: FontWeight.w800,
                          ),
                          ParaText(
                            isTextOverflow: false,
                            text:
                                'You can still add items and order with \n the store re-opens',
                            textSize: 12,
                            textColor: AppColors.primaryBlack,
                            textWeight: FontWeight.w400,
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      Image.asset(
                        'assets/images/unavailabe.jpg',
                        width: 100,
                        height: 100,
                      ),
                    ],
                  ), */
                  const SizedBox(height: 20),
                  Stack(
                    children: [
                      // Carousel container
                      CarouselSlider(
                        items: carouselImages
                            .map(
                              (item) => SizedBox(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(item),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                        options: CarouselOptions(
                          height: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 220
                              : Responsive.isMobile(context) ||
                                      Responsive.isMobileLarge(context)
                                  ? 180
                                  : Responsive.isTablet(context)
                                      ? 180
                                      : 220,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          aspectRatio: 16 / 9,
                          autoPlayInterval: const Duration(seconds: 3),
                        ),
                      ),
                      // Search overlay positioned on top of the carousel

/*

                      Obx(() {
                        return productController.isOverlayVisible.value
                            ? Positioned(
                                top: 0,
                                left: 10,
                                right: 10,
                                child: Container(
                                  // margin: const EdgeInsets.only(top: 10),
                                  height: screenSize.height * 0.2,
                                  width: screenSize.width * 0.9,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: productController
                                          .filterproductsList.isEmpty
                                      ? const HeadText(
                                          text:
                                              "No product found related to that name",
                                          textSize: 18,
                                          isTextOverflow: false,
                                        )
                                      : ListView.builder(
                                          itemCount: productController
                                              .filterproductsList.length,
                                          itemBuilder: (context, index) {
                                            final item = productController
                                                .filterproductsList[index];
                                            return ListTile(
                                              leading: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: CachedNetworkImage(
                                                  imageUrl: item.coverImg,
                                                  height: 50,
                                                  width: 50,
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      const Icon(Icons.error),
                                                ),
                                              ),
                                              title: Text(item.productName ??
                                                  item.categoryName),
                                              subtitle: Text(
                                                  "Category: ${item.categoryName}"),
                                              onTap: () {
                                                Get.toNamed(
                                                    Routes.productdetails,
                                                    arguments: item);
                                                productController
                                                    .isOverlayVisible
                                                    .value = false;
                                              },
                                            );
                                          },
                                        ),
                                ),
                              )
                            : const SizedBox.shrink();
                      }),
                    */
                    ],
                  ),
                  const SizedBox(height: 20),

                  SectionView(
                    title: "Shop by Category",
                    onTap: () {
                      // Get.toNamed(Routes.products,
                      //     arguments: productController.productsList);
                      Get.to(() => MainTabScreen(
                            initialTab: 1,
                          ));
                      //  MainTabScreen.mainTabKey.currentState?.switchToTab(1);
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        mainAxisSpacing: 20,

                        crossAxisCount: Responsive.isDesktop(context) ||
                                Responsive.isMobileLarge(context)
                            ? 5
                            : 3,
                        childAspectRatio: 4 / 4, // Adjust for card size
                      ),
                      itemCount: productController.categoriesList.length > 6
                          ? 6
                          : productController.categoriesList.length,
                      // Limit to 6 items
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final category =
                            productController.categoriesList[index];
                        return SizedBox(
                          height: 100,
                          child: CategoryCard(
                            category: category,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const HeadText(
                    text: 'Today\'s Featured',
                    textSize: 18,
                    textWeight: FontWeight.w700,
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Stack(
                    children: [
                      // Carousel container
                      CarouselSlider(
                        items: testimonialsImages
                            .map((item) => SizedBox(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage(item),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    /*  CachedNetworkImage(
                                      placeholder: (context, url) =>
                                          Shimmer.fromColors(
                                        baseColor: Colors.grey[300]!,
                                        highlightColor: Colors.grey[100]!,
                                        child: Container(
                                          color: Colors.grey[300],
                                        ),
                                      ),
                                      imageUrl: item,
                                      fit: BoxFit.cover,
                                      errorWidget: (context, url, error) =>
                                          const Icon(Icons.error),
                                    ), */
                                  ),
                                ))
                            .toList(),
                        options: CarouselOptions(
                          height: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 220
                              : Responsive.isMobile(context) ||
                                      Responsive.isMobileLarge(context)
                                  ? 180
                                  : Responsive.isTablet(context)
                                      ? 180
                                      : 220,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          aspectRatio: 16 / 9,
                          autoPlayInterval: const Duration(seconds: 3),
                        ),
                      ),
                      // Search overlay positioned on top of the carousel
                      Obx(() {
                        return productController.isOverlayVisible.value
                            ? Positioned(
                                top: 0,
                                left: 10,
                                right: 10,
                                child: Container(
                                  // margin: const EdgeInsets.only(top: 10),
                                  height: screenSize.height * 0.2,
                                  width: screenSize.width * 0.9,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: productController.productsList.isEmpty
                                      ? const HeadText(
                                          text:
                                              "No product found related to that name",
                                          textSize: 18,
                                          isTextOverflow: false,
                                        )
                                      : ListView.builder(
                                          itemCount: productController
                                              .productsList.length,
                                          itemBuilder: (context, index) {
                                            final item = productController
                                                .filterproductsList[index];
                                            return ListTile(
                                              leading: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: CachedNetworkImage(
                                                  placeholder: (context, url) =>
                                                      Shimmer.fromColors(
                                                    baseColor:
                                                        Colors.grey[300]!,
                                                    highlightColor:
                                                        Colors.grey[100]!,
                                                    child: Container(
                                                      height: 50,
                                                      width: 50,
                                                      color: Colors.grey[300],
                                                    ),
                                                  ),
                                                  imageUrl: item.coverImg,
                                                  height: 50,
                                                  width: 50,
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      const Icon(Icons.error),
                                                ),
                                              ),
                                              title: HeadText(
                                                  text: item.productName ??
                                                      item.categoryName),
                                              subtitle: HeadText(
                                                  text:
                                                      "Category: ${item.categoryName}"),
                                              onTap: () {
                                                Get.toNamed(
                                                    Routes.productdetails,
                                                    arguments: item);
                                                productController
                                                    .isOverlayVisible
                                                    .value = false;
                                              },
                                            );
                                          },
                                        ),
                                ),
                              )
                            : const SizedBox.shrink();
                      }),
                    ],
                  ),

                  const SizedBox(
                    height: 20,
                  ),
                  const HeadText(
                    text: 'Focus Today',
                    textSize: 18,
                    textWeight: FontWeight.w700,
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 240,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: productController.productsList
                          .where((product) =>
                              product.productDiscount >
                              0) // Filter only discounted products
                          .length,
                      itemBuilder: (context, index) {
                        final item = productController.productsList
                                .where(
                                    (product) =>
                                        product.productDiscount >
                                        0) // Same filter here
                                .toList()[
                            index]; // Convert filtered products to list

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0), // Add spacing
                          child: SizedBox(
                            width: 150, // Fixed width for each item
                            child: ProductCard(product: item),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),
                  // Removed Flexible, just use GridView directly
                  const HeadText(
                    text: 'Do more with VaVFoods',
                    textSize: 18,
                    textWeight: FontWeight.w800,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    // height: 200,
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 2 / 4,
                      ),
                      itemCount: productController.productsList.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final item = productController.productsList[index];

                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(Routes.productdetails, arguments: item);
                          },
                          child: SizedBox(child: ProductCard(product: item)),
                          // child: ExploreProductCard(
                          //   add: () {
                          //     cartController.addItemToCart(
                          //       CartModel(
                          //         cartId: "",
                          //         userId: Globals.userId!,
                          //         createdAt: Timestamp.now(),
                          //         updatedAt: Timestamp.now(),
                          //         productId: item.productId,
                          //         quantity: 1,
                          //         price: item.productPrice,
                          //         productImg: item.coverImg,
                          //         productQuantity: item.productQuantity,
                          //         productname: item.productName,
                          //       ),
                          //     );
                          //   },
                          //   cardOnTap: () {
                          //     Get.toNamed(
                          //       Routes.productdetails,
                          //       arguments: item,
                          //     );
                          //   },
                          //   name: item.productName,
                          //   imageUrl: item.coverImg,
                          //   price: item.productPrice.toString(),
                          //   originalPrice:
                          //       "₹${(item.productPrice + (item.productDiscount / 100 * item.productPrice)).toStringAsFixed(2)}",
                          //   discount: "${item.productDiscount}% OFF",
                          //   availability: item.stockQuantity > 0
                          //       ? "Currently available"
                          //       : "Out of stock",
                          // ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
