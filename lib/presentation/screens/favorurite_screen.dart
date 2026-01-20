// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:vavfoods/data/interfaces/api_interface.dart';
// import 'package:vavfoods/data/repositories/product_repository.dart';
// import 'package:vavfoods/data/services/firebase_services.dart';
// import 'package:vavfoods/routes/routes.dart';
//
// import '../../constants/app_colors.dart';
// import '../../controllers/wishlist_controller.dart';
// import '../widgets/mytext.dart';
//
// class FavoriteScreen extends StatefulWidget {
//   const FavoriteScreen({super.key});
//
//   @override
//   State<FavoriteScreen> createState() => _FavoriteScreenState();
// }
//
// class _FavoriteScreenState extends State<FavoriteScreen> {
//   final wishlistController = Get.find<WishlistController>();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     wishlistController.fetchWishlist();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     int columns;
//
//     if (screenWidth < 600) {
//       columns = 3; // Mobile
//     } else if (screenWidth < 900) {
//       columns = 4; // Large Mobile
//     } else if (screenWidth < 1200) {
//       columns = 5; // Tablet
//     } else {
//       columns = 6; // Desktop
//     }
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: AppColors.background,
//         // leading: IconButton(
//         //   onPressed: () {
//         //     Get.toNamed(Routes.tab);
//         //     // Get.back();
//         //   },
//         //   icon: const Icon(
//         //     Icons.chevron_left,
//         //     size: 30,
//         //   ),
//         // ),
//         title: Center(
//           child: HeadText(
//             text: 'Favorites',
//             textColor: AppColors.primaryBlack,
//             textWeight: FontWeight.w700,
//             textSize: 20,
//             textHeight: 18,
//           ),
//         ),
//         automaticallyImplyLeading: false,
//       ),
//       body: Obx(
//         () {
//           if (wishlistController.isLoading.value) {
//             return const Center(child: CupertinoActivityIndicator());
//           }
//           if (wishlistController.wishlist.isEmpty) {
//             return Center(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 100),
//                     Image.asset(
//                       'assets/images/emptyfav.jpeg',
//                       height: 200.0,
//                     ),
//                     const SizedBox(height: 30),
//                     HeadText(
//                       text: "WHERE IS THE LOVE?",
//                       textColor: AppColors.primaryBlack,
//                       textWeight: FontWeight.w700,
//                       textSize: 20,
//                       textHeight: 27,
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     HeadText(
//                       text:
//                           "Your wishlist is empty—let's fill it with\n everything you need!",
//                       textColor: AppColors.secondaryBlack,
//                       textWeight: FontWeight.w500,
//                       textSize: 16,
//                       textHeight: 21,
//                       isTextOverflow: false,
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     // InkWellButton(
//                     //     text: 'Start Shopping',
//                     //     onPressed: () {
//                     //       Get.toNamed(Routes.tab);
//                     //     }),
//                   ],
//                 ),
//               ),
//             );
//           }
//           return GridView.builder(
//             padding: const EdgeInsets.all(12.0),
//             itemCount: wishlistController.wishlist.length,
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: columns,
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//               childAspectRatio: 1.9 / 4,
//             ),
//             itemBuilder: (context, index) {
//               final product = wishlistController.wishlist[index];
//               return Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.white,
//                   border: Border.all(color: Colors.grey[300]!, width: 0.7),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Product Image
//                       GestureDetector(
//                         onTap: () {
//                           Get.toNamed(Routes.productdetails,
//                               arguments: product);
//                         },
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: CachedNetworkImage(
//                             imageUrl: product.coverImg,
//                             height: 120,
//                             width: double.infinity,
//                             fit: BoxFit.cover,
//                             progressIndicatorBuilder:
//                                 (context, url, downloadProgress) =>
//                                     const CupertinoActivityIndicator(),
//                             errorWidget: (context, url, error) =>
//                                 const Icon(Icons.error),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       // Product Name
//                       GestureDetector(
//                         onTap: () {
//                           Get.toNamed(Routes.productdetails,
//                               arguments: product);
//                         },
//                         child: HeadText(
//                           text: product.productName ?? "No Name",
//                           textColor: AppColors.primaryBlack,
//                           textWeight: FontWeight.w600,
//                           textSize: 16,
//                           maxLines: 1,
//                           isTextOverflow: true,
//                         ),
//                       ),
//                       // Price, Category, and Favorite Icon in a Row
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           // Price and Category in a Constrained Column
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 HeadText(
//                                   text:
//                                       '\$${product.productPrice?.toString() ?? "No price"}',
//                                   textColor: AppColors.primaryBlack,
//                                   textWeight: FontWeight.w500,
//                                   textSize: 14,
//                                 ),
//                                 const SizedBox(height: 4),
//                                 // Constrain the category name to avoid overflow
//                                 HeadText(
//                                   text: product.categoryName.toString(),
//                                   textColor: AppColors.primaryBlack,
//                                   textWeight: FontWeight.w500,
//                                   textSize: 12,
//                                   maxLines: 1,
//                                   isTextOverflow:
//                                       true, // Ensure overflow handling
//                                 ),
//                               ],
//                             ),
//                           ),
//                           // Favorite Icon
//                           Obx(() {
//                             bool isFavorited = wishlistController
//                                 .isInWishlist(product.productId);
//                             return IconButton(
//                               icon: Icon(
//                                 isFavorited
//                                     ? CupertinoIcons.heart_solid
//                                     : CupertinoIcons.heart,
//                                 color:
//                                     isFavorited ? Colors.red[400] : Colors.grey,
//                               ),
//                               onPressed: () async {
//                                 await wishlistController
//                                     .toggleWishlistItem(product.productId);
//                               },
//                             );
//                           }),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:googleapis/admob/v1.dart';
import 'package:vavfoods/data/interfaces/api_interface.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/data/services/firebase_services.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/routes/routes.dart';

import '../../constants/app_colors.dart';
import '../../controllers/wishlist_controller.dart';
import '../../globals/cart_globals.dart';
import '../widgets/mytext.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final WishlistController wishlistController = Get.put(WishlistController(
      productRepository: Get.put(ProductRepository(
          apiInterface: Get.put<ApiInterface>(FirebaseService())))));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.background,
        // leading: IconButton(
        //   onPressed: () {
        //     Get.toNamed(Routes.tab);
        //     // Get.back();
        //   },
        //   icon: const Icon(
        //     Icons.chevron_left,
        //     size: 30,
        //   ),
        // ),
        title: HeadText(
          text: 'Favourites',
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
          textSize: 20,
          textHeight: 18,
        ),
        automaticallyImplyLeading: false,
      ),
      body: Obx(
        () {
          if (wishlistController.isLoading.value) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (wishlistController.wishlist.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 100),
                    Image.asset(
                      'assets/images/emptyfav.jpeg',
                      height: 200.0,
                    ),
                    const SizedBox(height: 30),
                    HeadText(
                      text: "WHERE IS THE LOVE?",
                      textColor: AppColors.primaryBlack,
                      textWeight: FontWeight.w700,
                      textSize: 20,
                      textHeight: 27,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    HeadText(
                      text:
                          "Your wishlist is empty—let's fill it with\n everything you need!",
                      textColor: AppColors.secondaryBlack,
                      textWeight: FontWeight.w500,
                      textSize: 16,
                      textHeight: 21,
                      isTextOverflow: false,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    // InkWellButton(
                    //     text: 'Start Shopping',
                    //     onPressed: () {
                    //       Get.toNamed(Routes.tab);
                    //     }),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
              itemCount: wishlistController.wishlist.length,
              itemBuilder: (context, index) {
                final product = wishlistController.wishlist[index];
                return Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Container(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Stack(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image and discount
                              Stack(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Get.toNamed(Routes.productdetails,
                                          arguments: product);
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        imageUrl: product.coverImg,
                                        height: 180,
                                        width: 130,
                                        fit: BoxFit.cover,
                                        progressIndicatorBuilder: (context, url,
                                                downloadProgress) =>
                                            const CupertinoActivityIndicator(),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      top: -2,
                                      right: 0,
                                      child: Obx(() {
                                        bool isFavorited = wishlistController
                                            .isInWishlist(product.productId);
                                        return IconButton(
                                          onPressed: () async {
                                            await wishlistController
                                                .toggleWishlistItem(
                                                    product.productId);
                                          },
                                          icon: Icon(
                                            isFavorited
                                                ? CupertinoIcons.heart_solid
                                                : CupertinoIcons.heart,
                                            color: isFavorited
                                                ? Colors.red
                                                : Colors.grey,
                                            size: 25,
                                          ),
                                        );
                                      }))
                                ],
                              ),
                              SizedBox(width: 24),

                              // Details section
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  HeadText(
                                    text: product.productName ?? "No Name",
                                    textColor: AppColors.primaryBlack,
                                    textWeight: FontWeight.w800,
                                    textSize: 16,
                                    isTextOverflow: false,
                                    maxLines: 2,
                                  ),
                                  SizedBox(height: 7),
                                  HeadText(
                                    text: '${product.productDescription}',
                                    textSize: 14,
                                    textWeight: FontWeight.w500,
                                  ),
                                  SizedBox(
                                    height: 7,
                                  ),
                                  HeadText(
                                    text:
                                        ' ${product.productQuantity.toString() ?? "discount"}',
                                    // product.stockQuantity.toString() ??
                                    //     "discount",
                                    textColor: AppColors.primaryBlack,
                                    textWeight: FontWeight.w500,
                                    textSize: 14,
                                    isTextOverflow: false,
                                    maxLines: 2,
                                  ),
                                  SizedBox(height: 7),
                                  HeadText(
                                    text:
                                        ' \$${product.productPrice.toStringAsFixed(2) ?? "No price"}',
                                    // "\$${product.productPrice.toString()}" ??
                                    //     "No price",
                                    textColor: AppColors.primaryBlack,
                                    textWeight: FontWeight.w500,
                                    textSize: 14,
                                    isTextOverflow: false,
                                    maxLines: 2,
                                  ),
                                  SizedBox(
                                    height: 7,
                                  ),
                                  product.stockQuantity >= 1
                                      ? Container(
                                          height: 28,
                                          width: 100,
                                          decoration: BoxDecoration(
                                              color: AppColors.background,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color:
                                                      AppColors.primaryGreen)),
                                          child: Center(
                                            child: ParaText(
                                              text: "Available",
                                              textWeight: FontWeight.w500,
                                              textColor: AppColors.primaryGreen,
                                              textSize: 12,
                                            ),
                                          ),
                                        )
                                      : Container(
                                          height: 28,
                                          width: 150,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: AppColors.redColor),
                                            // color: AppColors.lightGrey,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Center(
                                            child: ParaText(
                                              text: "Currently Unavailable",
                                              textColor: AppColors.redColor,
                                              textWeight: FontWeight.w600,
                                              textSize: 12,
                                            ),
                                          ),
                                        ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              });
        },
      ),
    );
  }
}
