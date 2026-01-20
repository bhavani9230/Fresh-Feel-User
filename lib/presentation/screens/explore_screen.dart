import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/screens/maintab_screen.dart';
import 'package:vavfoods/presentation/screens/search_screen.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/product_card.dart';

import '../../constants/app_colors.dart';
import '../../controllers/explore_controller.dart';
import '../../data/interfaces/api_interface.dart';
import '../../data/services/firebase_services.dart';
import '../../routes/routes.dart';
import '../widgets/category_tile.dart';

class ExploreScreen extends StatefulWidget {
  ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final exploreController = Get.put(ExploreController(
      repository: ProductRepository(
          apiInterface: Get.put<ApiInterface>(FirebaseService()))));

  final cartController = Get.find<CartController>();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    exploreController.selectedCategoryId.value = '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: HeadText(
          text: 'Explore',
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
          textSize: 20,
          textHeight: 18,
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: IconButton(
                onPressed: () {
                  Get.toNamed(Routes.search);
                },
                icon: Icon(
                  CupertinoIcons.search,
                  color: Colors.black,
                )),
          )
        ],
      ),
      body: Obx(() {
        // Check if the category list is empty
        if (exploreController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else // Ensure the first category is selected
        if (exploreController.selectedCategoryId.value.isEmpty &&
            exploreController.categoriesList.isNotEmpty) {
          exploreController.selectedCategoryId.value =
              exploreController.categoriesList[0].categoryId;
          exploreController.fetchProductsByCategory(
              exploreController.categoriesList[0].categoryId);
        }

        return Row(
          children: [
            // Categories List on the Left
            Expanded(
              flex: 1,
              child: Container(
                width: 50,
                color: Colors.white,
                child: ListView.builder(
                  itemCount: exploreController.categoriesList.length,
                  itemBuilder: (context, index) {
                    final category = exploreController.categoriesList[index];
                    return GestureDetector(
                      onTap: () {
                        exploreController
                            .fetchProductsByCategory(category.categoryId);
                        exploreController.selectedCategoryId.value =
                            category.categoryId;
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: CategoryTile(
                          arg: 'show BG',
                          title: category.categoryName,
                          imageUrl: category.categoryImg,
                          isSelected:
                              exploreController.selectedCategoryId.value ==
                                  category.categoryId,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Products Grid on the Right
            Expanded(
              flex: 3,
              child: Container(
                color: AppColors.background,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Display Products Based on Selected Category
                    Expanded(
                      child: Obx(() {
                        if (exploreController.isLoading.value) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (exploreController.selectedCategoryProducts ==
                            null) {
                          return const Center(
                              child: HeadText(text: "No products available"));
                        } else {
                          return GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 2 / 4,
                              mainAxisSpacing: 1,
                              crossAxisSpacing: 1,
                            ),
                            itemCount: exploreController
                                .selectedCategoryProducts.length,
                            itemBuilder: (context, index) {
                              final product = exploreController
                                  .selectedCategoryProducts[index];
                              return GestureDetector(
                                onTap: () {},
                                child: ProductCard(product: product),
                                // child: ExploreProductsCard(
                                //   cardOnTap: () {
                                //     Get.toNamed(Routes.productdetails,
                                //         arguments: product);
                                //   },
                                //   add: () {
                                //     cartController.isLoading.value ? () :
                                //     cartController.addItemToCart(CartModel(
                                //       cartId: "",
                                //       userId: Globals.userId!,
                                //       createdAt: Timestamp.now(),
                                //       updatedAt: Timestamp.now(),
                                //       productId: product.productId,
                                //       quantity: 1,
                                //       price: product.productPrice,
                                //       productImg: product.coverImg,
                                //       productQuantity: product.productQuantity,
                                //       productname: product.productName,
                                //     ));
                                //   },
                                //   name: product.productName,
                                //   imageUrl: product.coverImg,
                                //   price:
                                //       "₹${product.productPrice.toStringAsFixed(2)}",
                                //   originalPrice:
                                //       "₹${(product.productPrice + (product.productDiscount / 100 * product.productPrice)).toStringAsFixed(2)}",
                                //   discount: "${product.productDiscount}% OFF",
                                //   availability: product.stockQuantity > 0
                                //       ? "Currently available"
                                //       : "Out of stock",
                                // ),
                              );
                            },
                          );
                        }
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
