/* import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/wishlist_controller.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/product_model.dart';
import 'package:vavfoods/data/models/wishlist_model.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/routes/routes.dart';
import '../../constants/app_colors.dart';
import '../../controllers/home_controller.dart';
import '../widgets/inkwell_button.dart';
import '../widgets/mytext.dart';
import '../../constants/responsive.dart';

class ProductdetailsScreen extends StatefulWidget {
  const ProductdetailsScreen({
    super.key,
  });

  @override
  State<ProductdetailsScreen> createState() => _ProductdetailsScreenState();
}

class _ProductdetailsScreenState extends State<ProductdetailsScreen> {
  final productController = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  final wishlistController = Get.find<WishlistController>();

  String? productId;
  @override
  void initState() {
    super.initState();

    productId = (Get.arguments as ProductModel?)?.productId;
    if (productId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        productController.fetchSingleProductById(productId!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Obx(() {
          final product = productController.selectedProducts.value;

          if (productController.isLoading.value) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          }

          if (product == null) {
            return const Center(
              child: ParaText(text: "No  product found"),
            );
          }
          bool isFavorited = wishlistController.isInWishlist(product.productId);
          return SafeArea(
            child: Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.background,
                leading: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(Icons.chevron_left),
                  iconSize: 30.0,
                ),
                centerTitle: true,
                title: ParaText(
                  text: "${product.productName} Details",
                  textSize: 20,
                ),
                actions: [
                  IconButton(
                    onPressed: () {
                      // Handle exit logic here
                    },
                    icon: const Icon(Icons.share),
                  ),
                ],
              ),
              body: Padding(
                padding: Responsive.isDesktop(context) ||
                        Responsive.isDesktopLarge(context)
                    ? const EdgeInsets.all(100.0)
                    : Responsive.isTablet(context) ||
                            Responsive.isMobileLarge(context)
                        ? const EdgeInsets.all(50)
                        : const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Center(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.start,
                      spacing: 20,
                      runSpacing: 20,
                      alignment: WrapAlignment.center,
                      children: [
                        SizedBox(
                            width: Responsive.isDesktop(context) ||
                                    Responsive.isDesktopLarge(context)
                                ? 600
                                : Responsive.isTablet(context) ||
                                        Responsive.isMobileLarge(context)
                                    ? 400
                                    : 300,
                            child: CachedNetworkImage(
                              imageUrl: product!.coverImg,
                              width: Responsive.isDesktop(context) ||
                                      Responsive.isDesktopLarge(context)
                                  ? 600
                                  : Responsive.isTablet(context) ||
                                          Responsive.isMobile(context)
                                      ? 400
                                      : 300,
                              height: Responsive.isDesktop(context) ||
                                      Responsive.isDesktopLarge(context)
                                  ? 400
                                  : Responsive.isTablet(context) ||
                                          Responsive.isMobile(context)
                                      ? 300
                                      : 200,
                            )),
                        // Product Information
                        SizedBox(
                          width: 500, // Adjust width to control how it wraps
                          child: Container(
                            width: Responsive.isDesktop(context) ||
                                    Responsive.isDesktopLarge(context)
                                ? 400
                                : Responsive.isTablet(context) ||
                                        Responsive.isMobileLarge(context)
                                    ? 300
                                    : 200, // Wider on desktop
                            // Narrower on mobile
                            padding: Responsive.isDesktop(context) ||
                                    Responsive.isDesktopLarge(context)
                                ? const EdgeInsets.all(
                                    20.0) // More padding on desktop
                                : const EdgeInsets.all(
                                    10.0), // Less padding on mobile
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Name and Heart Button in a Row
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    HeadText(
                                      text: product.productName.toString(),
                                      textSize: Responsive.isDesktop(context) ||
                                              Responsive.isDesktopLarge(context)
                                          ? 30
                                          : 24,
                                      textWeight: FontWeight.w700,
                                    ),
                                    Obx(() {
                                      bool isFavorited = wishlistController
                                          .isInWishlist(product.productId);
                                      return IconButton(
                                        icon: Icon(
                                          isFavorited
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: isFavorited
                                              ? Colors.red
                                              : Colors.grey,
                                        ),
                                        onPressed: () async {
                                          await wishlistController
                                              .toggleWishlistItem(
                                                  product.productId);
                                        },
                                      );
                                    }),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                // Product Weight and Price
                                HeadText(
                                  // text: '1Kg, Price',
                                  text:
                                      "${product.stockQuantity.toString()}Kgs in stock",
                                  textSize: Responsive.isDesktop(context) ||
                                          Responsive.isDesktopLarge(context)
                                      ? 18
                                      : 16,
                                  textColor: AppColors.primaryBlack,
                                ),
                                const SizedBox(height: 16),
                                // Quantity Selector
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            /*  if (_quantity > 1) {
                                              setState(() {
                                                _quantity--;
                                              });
                                            } */
                                          },
                                          icon: const Icon(Icons.remove),
                                          color: Colors.black,
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.grey,
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: SizedBox(
                                              width: 50,
                                              height: 30,
                                              child: Center(
                                                child: HeadText(
                                                  text: /* '$_quantity' */
                                                      product.productQuantity
                                                          .toString(),
                                                  textSize: 18,
                                                  textWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            // setState(() {
                                            //   _quantity++;
                                            // });
                                          },
                                          icon: const Icon(Icons.add),
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                    HeadText(
                                      text: /* '\$4.99' */
                                          "\$${product.productPrice.toString()}",
                                      textSize: Responsive.isDesktop(context) ||
                                              Responsive.isDesktopLarge(context)
                                          ? 28
                                          : 24,
                                      textWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                // Product Details Expansion Tile
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.secondaryBackground,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: ExpansionTile(
                                    title: HeadText(
                                      text: 'Product Details',
                                      textColor: AppColors.primaryBlack,
                                      textSize: Responsive.isDesktop(context) ||
                                              Responsive.isDesktopLarge(context)
                                          ? 18
                                          : 16,
                                      textWeight: FontWeight.w600,
                                    ),
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        padding: EdgeInsets.all(10),
                                        child: HeadText(
                                          isTextOverflow: false,
                                          text: product.productDescription,
                                          textSize: 14,
                                          textColor: AppColors.primaryBlack,
                                          textWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                    tilePadding: const EdgeInsets.symmetric(
                                        horizontal: 16.0),
                                    collapsedShape:
                                        const RoundedRectangleBorder(
                                      side: BorderSide.none,
                                    ),
                                    shape: const RoundedRectangleBorder(
                                      side: BorderSide.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.secondaryBackground,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: ExpansionTile(
                                    title: HeadText(
                                      text: product.productDescription,
                                      textColor: AppColors.primaryBlack,
                                      textSize: Responsive.isDesktop(context) ||
                                              Responsive.isDesktopLarge(context)
                                          ? 18
                                          : 16,
                                      textWeight: FontWeight.w600,
                                    ),
                                    children: <Widget>[
                                      Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(10),
                                        child: HeadText(
                                          isTextOverflow: false,
                                          text:
                                              'Apples are nutritious. They may be good for weight loss and heart health. Eating apples as part of a varied diet is beneficial.',
                                          textSize: 14,
                                          textColor: AppColors.primaryBlack,
                                          textWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                    tilePadding: const EdgeInsets.symmetric(
                                        horizontal: 16.0),
                                    backgroundColor:
                                        AppColors.secondaryBackground,
                                    collapsedBackgroundColor:
                                        AppColors.secondaryBackground,
                                    collapsedIconColor: AppColors.primaryBlack,
                                    iconColor: AppColors.primaryBlack,
                                    collapsedShape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 40),
                                Center(
                                  child: InkWellButton(
                                    text: 'Add to Cart',
                                    onPressed: () {
                                      //add to cart
                                      cartController.addItemToCart(
                                          CartModel(
                                              cartId:'',
                                              userId: Globals.userId!,
                                              createdAt: Timestamp.now(),
                                              updatedAt: Timestamp.now(),
                                              productId: product.productId ,
                                              quantity: product.productQuantity,
                                              price: product.productPrice,
                                              productImg: product.coverImg,
                                              productQuantity: product.productQuantity,
                                              productname: product.productName,
                                            )
                                      );

                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

/*   // Extracted Widget to handle Product Information
  Widget _buildProductInformation() {
    return 
    
 
 
  } */
}
 */

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/constants/responsive.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/controllers/home_controller.dart';
import 'package:vavfoods/controllers/wishlist_controller.dart';
import 'package:vavfoods/data/models/cart_data_model.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/product_model.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/cart_bottom_bar.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/product_card.dart';
import 'package:vavfoods/routes/routes.dart';
import '../../globals/cart_globals.dart';
import '../widgets/ex_product_card.dart';
import 'maintab_screen.dart';

class ProductdetailsScreen extends StatefulWidget {
  const ProductdetailsScreen({super.key});

  @override
  State<ProductdetailsScreen> createState() => _ProductdetailsState();
}

class _ProductdetailsState extends State<ProductdetailsScreen> {
  final productController = Get.find<ProductController>();
  final cartController = Get.find<CartController>();
  final wishlistController = Get.find<WishlistController>();
  Rx<CartModel?> cartModel = Rx<CartModel?>(null);
  final exploreCardController = Get.find<ExploreCardController>();

  dynamic cartProductData = Get.arguments;

  @override
  void initState() {
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    if (cartProductData is ProductModel) {
      productController.productId = cartProductData.productId;
    } else if (cartProductData is Map<String, dynamic>) {
      productController.productId = cartProductData['cart_product'];
    }

    if (productController.productId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await productController
            .fetchSingleProductById(productController.productId!);
        setState(() {});
        cartController.getCartIdByProductId(productController.productId!);

        final selectedProduct = productController.selectedProducts.value;
        if (selectedProduct != null) {
          // Fetch related products for product details only
          await productController
              .fetchRelatedProducts(selectedProduct.categoryId);
        }
      });
    }
  }

  @override
  void dispose() {
    productController.isSetHomeState.value = true;
    if (CartGlobals.productCartData[productController.productId]!
        .isCartProductChanged.value) {
      exploreCardController.updateItemToCart(CartGlobals
          .productCartData[productController.productId]!.cartId.value);
    }

    cartController.fetchCartItems();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    exploreCardController.initializeProduct(productController.productId!);

    return Obx(() {
      final product = productController.selectedProducts.value;

      if (productController.isLoading.value) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: const Center(
            child: CupertinoActivityIndicator(),
          ),
        );
      }
      if (product == null) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: const Center(
            child: ParaText(text: "No  product found"),
          ),
        );
      }

      return SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.lightGrey,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            scrolledUnderElevation: 0,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(
                    Icons.arrow_back_ios,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Center(
                    child: HeadText(
                      text: product.productName,
                      textSize: 18,
                      textWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // Icon(Icons.share_outlined, size: 24),
              ],
            ),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(color: AppColors.lightGrey),
                  child: Center(
                    child: SizedBox(
                      width: Responsive.isDesktopLarge(context) ||
                              Responsive.isDesktop(context)
                          ? screenSize.width * 0.85
                          : screenSize.width,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                  decoration: BoxDecoration(
                                      color: AppColors.background,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(14.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CarouselSlider(
                                          items: product.urlImages
                                              .map((imageUrl) => Container(
                                                    decoration: BoxDecoration(
                                                        border: Border.all(
                                                            width: 0.1,
                                                            color: AppColors
                                                                .secondaryBlack),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12)),
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 16,
                                                          horizontal: 12),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                        child:
                                                            CachedNetworkImage(
                                                          imageUrl: imageUrl,
                                                          fit: BoxFit.contain,
                                                        ),
                                                      ),
                                                    ),
                                                  ))
                                              .toList(),
                                          options: CarouselOptions(
                                            height: Responsive.isDesktop(
                                                        context) ||
                                                    Responsive.isDesktopLarge(
                                                        context)
                                                ? 360
                                                : Responsive.isMobile(
                                                            context) ||
                                                        Responsive
                                                            .isMobileLarge(
                                                                context)
                                                    ? 300
                                                    : Responsive.isTablet(
                                                            context)
                                                        ? 330
                                                        : 320,
                                            autoPlay: false,
                                            enlargeCenterPage: true,
                                            aspectRatio: 16 / 9,
                                            // autoPlayInterval:
                                            //     const Duration(seconds: 3),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        Divider(
                                          thickness: 1.8,
                                          color: AppColors.lightGrey,
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ),
                                        product.stockQuantity >= 1
                                            ? Container(
                                                height: 28,
                                                width: 100,
                                                decoration: BoxDecoration(
                                                  color: AppColors
                                                      .background, // Background color
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8), // Rounded corners
                                                  border: Border.all(
                                                    // Adding the border
                                                    color: AppColors
                                                        .secondaryGreen, // Set your desired border color here
                                                    width:
                                                        1, // Set the width of the border
                                                  ),
                                                ),
                                                child: Center(
                                                  child: ParaText(
                                                    text: "Available",
                                                    textWeight: FontWeight.w500,
                                                    textColor: AppColors
                                                        .secondaryGreen,
                                                    textSize: 12,
                                                  ),
                                                ),
                                              )
                                            : Container(
                                                height: 28,
                                                width: 150,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color:
                                                          AppColors.redColor),
                                                  // color: AppColors.lightGrey,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Center(
                                                  child: ParaText(
                                                    text:
                                                        "Currently Unavailable",
                                                    textColor:
                                                        AppColors.redColor,
                                                    textWeight: FontWeight.w600,
                                                    textSize: 12,
                                                  ),
                                                ),
                                              ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            HeadText(
                                              text: product.productName,
                                              textWeight: FontWeight.w600,
                                              textSize: 16,
                                            ),
                                            Obx(() {
                                              bool isFavorited =
                                                  wishlistController
                                                      .isInWishlist(
                                                          product.productId);
                                              return IconButton(
                                                icon: Icon(
                                                  size: 32,
                                                  isFavorited
                                                      ? CupertinoIcons
                                                          .heart_solid
                                                      : CupertinoIcons.heart,
                                                  color: isFavorited
                                                      ? Colors.red[400]
                                                      : Colors.grey,
                                                ),
                                                onPressed: () async {
                                                  await wishlistController
                                                      .toggleWishlistItem(
                                                          product.productId);
                                                },
                                              );
                                            }),
                                          ],
                                        ),
                                        SizedBox(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  ParaText(
                                                    text:
                                                        product.productQuantity,
                                                    textSize: 14,
                                                  ),
                                                  const SizedBox(
                                                    height: 2,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      product.productDiscount >=
                                                              1
                                                          ? Row(
                                                              children: [
                                                                HeadText(
                                                                  text:
                                                                      '\$${(product.productPrice - product.productDiscount).toStringAsFixed(2)}',
                                                                  textColor:
                                                                      AppColors
                                                                          .primaryBlack,
                                                                  textSize: 14,
                                                                  textWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                                const SizedBox(
                                                                  width: 2,
                                                                ),
                                                                Text(
                                                                  '\$${product.productPrice.toStringAsFixed(2)}',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .grey,
                                                                    fontSize:
                                                                        12,
                                                                    decoration:
                                                                        TextDecoration
                                                                            .lineThrough,
                                                                  ),
                                                                ),
                                                              ],
                                                            )
                                                          : HeadText(
                                                              text:
                                                                  '\$${product.productPrice.toStringAsFixed(2)}',
                                                              textColor: AppColors
                                                                  .primaryBlack,
                                                              textSize: 14,
                                                              textWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                    ],
                                                  ),
                                                  // HeadText(
                                                  //   text:
                                                  //       '\$${product.productPrice}',
                                                  //   textSize: 16,
                                                  //   textWeight: FontWeight.w600,
                                                  // ),
                                                ],
                                              ),
                                              product.stockQuantity < 1
                                                  ? GestureDetector(
                                                      onTap: () {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                                const SnackBar(
                                                                    content: Text(
                                                                        'We will surely notify when the stock is available')));
                                                      },
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .secondaryGreen,
                                                                width: 1.0),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        6)),
                                                        child: Center(
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: HeadText(
                                                              text: "Notify Me",
                                                              textSize: 16,
                                                              textWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              textColor: AppColors
                                                                  .secondaryGreen,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  : GestureDetector(
                                                      onTap:
                                                          exploreCardController
                                                                  .isLoading
                                                                  .value
                                                              ? null
                                                              : () async {
                                                                  final effectivePrice = product.productDiscount > 0
                                              ? product.productPrice - product.productDiscount
                                              : product.productPrice;

                                                                  await exploreCardController
                                                                      .addItemToCart(
                                                                          CartModel(
                                                                    cartId: '',
                                                                    userId: Globals
                                                                        .userId!,
                                                                    createdAt:
                                                                        Timestamp
                                                                            .now(),
                                                                    updatedAt:
                                                                        Timestamp
                                                                            .now(),
                                                                    productId:
                                                                        product
                                                                            .productId,
                                                                    quantity:
                                                                        1.obs,
                                                                    price: effectivePrice,
                                                                    productImg:
                                                                        product
                                                                            .coverImg,
                                                                    productQuantity:
                                                                        product
                                                                            .productQuantity,
                                                                    productname:
                                                                        product
                                                                            .productName,
                                                                  ));
                                                                },
                                                      child: Container(
                                                        height: 40,
                                                        width: 112,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                              width: 0.2,
                                                              color: AppColors
                                                                  .secondaryBlack),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6),
                                                        ),
                                                        child: exploreCardController
                                                                .isLoading.value
                                                            ? Padding(
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    vertical:
                                                                        2.0),
                                                                child: Center(
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    color: AppColors
                                                                        .primaryGreen,
                                                                    strokeWidth:
                                                                        2,
                                                                  ),
                                                                ),
                                                              )
                                                            : CartGlobals
                                                                            .productCartData[productController
                                                                                .productId]
                                                                            ?.cartId
                                                                            .value !=
                                                                        null &&
                                                                    CartGlobals
                                                                            .productCartData[productController.productId]
                                                                            ?.cartId
                                                                            .value !=
                                                                        ''
                                                                ? Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Center(
                                                                          child: IconButton(
                                                                              onPressed: () {
                                                                                exploreCardController.decrementQuantity(CartGlobals.productCartData[productController.productId]!.cartId.value);
                                                                              },
                                                                              icon: Icon(
                                                                                Icons.remove,
                                                                                color: AppColors.secondaryGreen,
                                                                              ))),
                                                                      Center(
                                                                        child:
                                                                            HeadText(
                                                                          text:
                                                                              '${CartGlobals.productCartData[productController.productId]!.cartItemQuantity.value}',
                                                                          textSize:
                                                                              18,
                                                                          textWeight:
                                                                              FontWeight.bold,
                                                                          textColor:
                                                                              AppColors.secondaryGreen,
                                                                        ),
                                                                      ),
                                                                      Center(
                                                                          child: IconButton(
                                                                              onPressed: () {
                                                                                exploreCardController.incrementQuantity(CartGlobals.productCartData[productController.productId]!.cartId.value);
                                                                              },
                                                                              icon: Icon(
                                                                                Icons.add,
                                                                                color: AppColors.secondaryGreen,
                                                                              ))),
                                                                    ],
                                                                  )
                                                                : Container(
                                                                    decoration: BoxDecoration(
                                                                        border: Border.all(
                                                                            color: AppColors
                                                                                .secondaryGreen,
                                                                            width:
                                                                                1.0),
                                                                        borderRadius:
                                                                            BorderRadius.circular(6)),
                                                                    child:
                                                                        Center(
                                                                      child:
                                                                          HeadText(
                                                                        text:
                                                                            "ADD",
                                                                        textSize:
                                                                            16,
                                                                        textWeight:
                                                                            FontWeight.bold,
                                                                        textColor:
                                                                            AppColors.secondaryGreen,
                                                                      ),
                                                                    ),
                                                                  ),
                                                      ),
                                                    )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                              const SizedBox(
                                height: 20,
                              ),
                              Container(
                                width: double.infinity,
                                // height: 140,
                                decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const HeadText(
                                          text: "Description",
                                          textSize: 18,
                                          textWeight: FontWeight.w600),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      HeadText(
                                        text: product.productDescription,
                                        textSize: 14,
                                        textWeight: FontWeight.w500,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      HeadText(
                                          text: "Related Products",
                                          textSize: 18,
                                          textWeight: FontWeight.w600),
                                      SizedBox(
                                        height: 12,
                                      ),
                                      SizedBox(height: 12),
                                      Obx(
                                        () {
                                          // Show loading indicator if the list is empty
                                          if (productController
                                              .relatedProductsList.isEmpty) {
                                            return Center(
                                                child:
                                                    CircularProgressIndicator());
                                          }

                                          return SizedBox(
                                            height: 265,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: productController
                                                          .relatedProductsList
                                                          .length <=
                                                      10
                                                  ? productController
                                                      .relatedProductsList
                                                      .length
                                                  : 10,
                                              itemBuilder: (context, index) {
                                                final product = productController
                                                    .relatedProductsList[index];

                                                return SizedBox(
                                                  width: 150,
                                                  child: ProductCard(
                                                      product: product),
                                                );
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (CartGlobals.productCartData[productController.productId]
                          ?.cartId.value !=
                      null &&
                  CartGlobals.productCartData[productController.productId]
                          ?.cartId.value !=
                      '')
                CartBottomBar(
                  cartId: CartGlobals
                      .productCartData[productController.productId]!
                      .cartId
                      .value,
                  cartQuantity: CartGlobals
                      .productCartData[productController.productId]!
                      .cartItemQuantity
                      .value,
                  cartItemPrice: CartGlobals
                      .productCartData[productController.productId]!
                      .cartItemPrice
                      .value,
                  imageUrl: CartGlobals
                      .productCartData[productController.productId]!
                      .cartImageUrl
                      .value,
                  onTap: () async {
                    await exploreCardController
                        .goToCart(productController.productId!);
                  },
                ),
              // Container(
              //     decoration: BoxDecoration(
              //         color: AppColors.background,
              //         borderRadius: BorderRadius.circular(8)),
              //     child: Padding(
              //       padding: const EdgeInsets.all(12.0),
              //       child: Column(
              //         children: [
              //           Container(
              //             decoration: BoxDecoration(
              //                 // border: Border.all(width: 1),
              //                 ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children: [
              //                 //need to implement in v2
              //                 // Row(
              //                 //   children: [
              //                 //     Container(
              //                 //       decoration: BoxDecoration(
              //                 //           // border: Border.all(width: 1),
              //                 //           ),
              //                 //       child: Padding(
              //                 //         padding: const EdgeInsets.all(4.0),
              //                 //         child: Column(
              //                 //           crossAxisAlignment:
              //                 //               CrossAxisAlignment.start,
              //                 //           children: [
              //                 //             HeadText(
              //                 //               text:
              //                 //                   "${count.value} Items | ₹${product.productPrice * count.value}",
              //                 //               textColor: AppColors.primaryBlack,
              //                 //               textSize: 14,
              //                 //               textWeight: FontWeight.w700,
              //                 //             ),
              //                 //             ParaText(
              //                 //               text: "Add more to save more",
              //                 //               textWeight: FontWeight.w600,
              //                 //               textSize: 12,
              //                 //               letterSpacing: 0.1,
              //                 //             )
              //                 //           ],
              //                 //         ),
              //                 //       ),
              //                 //     ),
              //                 //   ],
              //                 // ),
              //                 GestureDetector(
              //                   onTap: () {
              //                     //need to implement in v2
              //                     // async {
              //                     //   await productController
              //                     //       .fetchCartItem(product.productId);
              //                     //
              //                     //   if (cartModel.value != null && count > 1) {
              //                     //     await cartController.updateCartItem(
              //                     //       cartModel.value!.cartId,
              //                     //       count.value,
              //                     //       product.productPrice * count.value,
              //                     //     );
              //                     //   }
              //                     //   cartController.fetchCartItems();
              //
              //                     // Get the TabController from GetX
              //                     // Navigator.pop(context);
              //                     // if (MainTabScreen.mainTabKey.currentState != null) {
              //                     //   MainTabScreen.mainTabKey.currentState?.switchToTab(2);
              //                     // } else {
              //                     //   Get.offAll(() => MainTabScreen());
              //                     //   WidgetsBinding.instance.addPostFrameCallback((_) {
              //                     //     MainTabScreen.mainTabKey.currentState?.switchToTab(2);
              //                     //   });
              //                     // }
              //                     Get.to(()=>MainTabScreen(initialTab: 2,));
              //                   },
              //                   child: Container(
              //                     height: 48,
              //                     width: screenSize.width * 0.5,
              //                     decoration: BoxDecoration(
              //                         color: AppColors.secondaryGreen,
              //                         borderRadius: BorderRadius.circular(8)),
              //                     child: Center(
              //                       child: HeadText(
              //                         text: "Go to Cart",
              //                         textColor: AppColors.background,
              //                         textWeight: FontWeight.w600,
              //                         textSize: 14,
              //                       ),
              //                     ),
              //                   ),
              //                 )
              //               ],
              //             ),
              //           )
              //         ],
              //       ),
              //     ))
            ],
          ),
        ),
      );
    });
  }
}
