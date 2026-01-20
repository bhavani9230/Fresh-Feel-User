import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/constants/responsive.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/explore_controller.dart';
import 'package:vavfoods/controllers/home_controller.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/category_tile.dart';
import 'package:vavfoods/presentation/widgets/explore_product_card.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/product_card.dart';
import 'package:vavfoods/presentation/widgets/rounded_textfield.dart';
import 'package:vavfoods/routes/routes.dart';

class SearchScreen extends StatefulWidget {
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final productController = Get.find<ProductController>();
  final exploreController = Get.find<ExploreController>();
  final cartController = Get.find<CartController>();

  @override
  void dispose() {
    productController.filterItems('');
    productController.searchController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: () async {
        productController.searchController.clear();
        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          title: RoundedTextField(
            controller: productController.searchController,
            hintText: "Search For Products",
            prefixIcon: Icons.search,
            onChanged: (value) {
              productController.filterItems(value);
            },
          ),
          backgroundColor: AppColors.background,
          elevation: 0,
        ),
        body: Obx(
          () => SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: productController.filterproductsList.length < 1 &&
                      productController.filterCategoriesList.length < 1
                  ? Center(
                      child: Text(
                      'No Results Found',
                      style: TextStyle(fontSize: 18),
                    ))
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Milky Refreshments Section
                        HeadText(
                          text: "Keep Exploring",
                          textColor: AppColors.primaryBlack,
                          textWeight: FontWeight.w600,
                          textSize: 17,
                        ),
                        const SizedBox(height: 10),

                        // Display filtered products
                        Obx(
                          () => SizedBox(
                            height: 250,
                            width: double.infinity,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount:
                                  productController.filterproductsList.length,
                              itemBuilder: (context, index) {
                                final product =
                                    productController.filterproductsList[index];
                                return GestureDetector(
                                  onTap: () {
                                    // Navigate to product details page
                                  },
                                  child: SizedBox(
                                      width: 150,
                                      child: ProductCard(product: product)),
                                  // child: ExploreProductsCard(
                                  //   cardOnTap: () {
                                  //     Get.toNamed(Routes.productdetails,
                                  //         arguments: product);
                                  //   },
                                  //   add: () {
                                  //     cartController.addItemToCart(CartModel(
                                  //         cartId: "",
                                  //         userId: Globals.userId!,
                                  //         createdAt: Timestamp.now(),
                                  //         updatedAt: Timestamp.now(),
                                  //         productId: product.productId,
                                  //         quantity: 1,
                                  //         price: product.productPrice,
                                  //         productImg: product.coverImg,
                                  //         productQuantity: product.productQuantity,
                                  //         productname: product.productName));
                                  //   },
                                  //   name: product.productName,
                                  //   imageUrl: product.coverImg,
                                  //   price: "₹${product.productPrice.toStringAsFixed(2)}",
                                  //   originalPrice:
                                  //   "₹${(product.productPrice + (product.productDiscount / 100 * product.productPrice)).toStringAsFixed(2)}",
                                  //   discount: "${product.productDiscount}% OFF",
                                  //   availability: product.stockQuantity > 0
                                  //       ? "Currently available"
                                  //       : "Out of stock",
                                  // ),
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        // Popular Searches Section
                        HeadText(
                          text: "POPULAR SEARCHES",
                          textColor: AppColors.primaryBlack,
                          textSize: 18,
                          textWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 130,
                          child: Obx(
                            () => ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount:
                                  exploreController.categoriesList.length,
                              itemBuilder: (context, index) {
                                final category =
                                    exploreController.categoriesList[index];
                                return GestureDetector(
                                  onTap: () async {
                                    final selectedCategoryId =
                                        category.categoryId;
                                    if (selectedCategoryId != null) {
                                      await productController
                                          .fetchProductsByCategory(
                                              selectedCategoryId);
                                      exploreController.selectedCategoryId
                                          .value = selectedCategoryId;
                                      Get.toNamed(Routes.categoryproducts,
                                          arguments: category);
                                    } else {
                                      // Handle the case when categoryId is null (e.g., show a message or do nothing)
                                      print(
                                          'Category ID is null, cannot fetch products.');
                                    }
                                  },
                                  child: Container(
                                    height: 80,
                                    width: 90,
                                    child: CategoryTile(
                                      title: category.categoryName,
                                      imageUrl: category.categoryImg,
                                      isSelected: exploreController
                                              .selectedCategoryId.value ==
                                          category.categoryId,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        SizedBox(height: 20),
                        HeadText(
                          text: "Take a Closer Look",
                          textColor: AppColors.primaryBlack,
                          textSize: 18,
                          textWeight: FontWeight.w700,
                        ),
                        SizedBox(height: 10),
                        Obx(
                          () => Container(
                            height: 250,
                            width: double.infinity,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: productController.productsList.length,
                              itemBuilder: (context, index) {
                                final product =
                                    productController.productsList[index];
                                return SizedBox(
                                    width: 150,
                                    child: ProductCard(product: product));
                                // return ExploreProductsCard(
                                //   cardOnTap: () {
                                //     Get.toNamed(Routes.productdetails,
                                //         arguments: product);
                                //   },
                                //   add: () {
                                //     // Create a CartModel to pass to the CartController
                                //     cartController.addItemToCart(CartModel(
                                //         cartId: "",
                                //         userId: Globals.userId!,
                                //         createdAt: Timestamp.now(),
                                //         updatedAt: Timestamp.now(),
                                //         productId: product.productId,
                                //         quantity: 1,
                                //         price: product.productPrice,
                                //         productImg: product.coverImg,
                                //         productQuantity: product.productQuantity,
                                //         productname: product.productName));
                                //   },
                                //   name: product.productName,
                                //   imageUrl: product.coverImg,
                                //   price: "₹${product.productPrice.toStringAsFixed(2)}",
                                //   originalPrice:
                                //   "₹${(product.productPrice + (product.productDiscount / 100 * product.productPrice)).toStringAsFixed(2)}",
                                //   discount: "${product.productDiscount}% OFF",
                                //   availability: product.stockQuantity > 0
                                //       ? "Currently available"
                                //       : "Out of stock",
                                // );
                              },
                            ),
                          ),
                        )
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
