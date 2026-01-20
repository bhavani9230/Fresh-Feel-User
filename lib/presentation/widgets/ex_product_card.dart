/* import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../constants/app_colors.dart';
import '../../routes/routes.dart';
import 'mytext.dart';

class ExploreProductCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String price;
  final String originalPrice;
  final String discount;
  final String availability;
  final VoidCallback add;
  final VoidCallback cardOnTap;

  const ExploreProductCard({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.availability,
    required this.add,
    required this.cardOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          Routes.productdetails,
        );
      },
      child: SizedBox(
        child: Card(
          color: AppColors.background,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              height: 60,
                              width: 100,
                              color: Colors.grey[300],
                            ),
                          ),
                          imageUrl: imageUrl,
                          height: 60,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                HeadText(
                  text: name,
                  textColor: AppColors.primaryBlack,
                  textSize: 14,
                ),
                HeadText(
                  text: availability,
                  textColor: AppColors.secondaryBlack,
                  textWeight: FontWeight.w200,
                  textSize: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeadText(
                          text: price,
                          textColor: AppColors.TertiaryGreen,
                          textSize: 13,
                          textWeight: FontWeight.w600,
                        ),
                        HeadText(
                          text: originalPrice,
                          textColor: Colors.grey,
                          textSize: 12,
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: onTap,
                      child: HeadText(
                        text: "ADD",
                        textColor: AppColors.background,
                        textWeight: FontWeight.w500,
                        textSize: 10,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryGreen,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        minimumSize: const Size(10, 8),
                      ),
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
}
 */

import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';

import '../../constants/responsive.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/home_controller.dart';
import '../../data/models/cart_model.dart';
import 'mytext.dart';

class ExploreProductCard extends StatefulWidget {
  final String name;
  final String imageUrl;
  final String price;
  final String originalPrice;
  final String discount;
  final String availability;
  final VoidCallback add;
  final VoidCallback cardOnTap;

  const ExploreProductCard({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.availability,
    required this.add,
    required this.cardOnTap,
  });

  @override
  State<ExploreProductCard> createState() => _ExploreProductCardState();
}

class _ExploreProductCardState extends State<ExploreProductCard> {
  final productController = Get.find<ProductController>();
  final cartController = Get.find<CartController>();
  RxInt count = 0.obs;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        color: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Center(
                    child: InkWell(
                      onTap: widget.cardOnTap,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          imageUrl: widget.imageUrl,
                          height: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 150
                              : Responsive.isMobile(context) ||
                                      Responsive.isMobileLarge(context)
                                  ? 60
                                  : Responsive.isTablet(context)
                                      ? 60
                                      : 60,
                          width: Responsive.isDesktop(context) ||
                                  Responsive.isDesktopLarge(context)
                              ? 150
                              : Responsive.isMobile(context) ||
                                      Responsive.isMobileLarge(context)
                                  ? 100
                                  : Responsive.isTablet(context)
                                      ? 100
                                      : 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              HeadText(
                text: widget.name,
                textColor: AppColors.primaryBlack,
                textSize: 14,
              ),
              HeadText(
                text: widget.availability,
                textColor: AppColors.secondaryBlack,
                textWeight: FontWeight.w200,
                textSize: 8,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeadText(
                        text: widget.price,
                        textColor: AppColors.TertiaryGreen,
                        textSize: 13,
                        textWeight: FontWeight.w600,
                      ),
                      HeadText(
                        text: widget.originalPrice,
                        textSize: 10,
                        textColor: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                        textWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // HeadText(
                      //   text: '\$${widget.product.productPrice}',
                      //   textColor: AppColors.primaryBlack,
                      //   textSize: 16.8,
                      //   textWeight: FontWeight.w600,
                      // ),
                      Obx(
                        () => Container(
                          child: count.value >= 1
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4.0, vertical: 2.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Colors.grey
                                            .shade300), // Light border for the container
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Decrement Button
                                      InkWell(
                                        onTap: () {
                                          count.value--;
                                          if (count.value < 1) {
                                            count.value =
                                                0; // Prevent going below 0
                                          }
                                        },
                                        child: Icon(
                                          Icons.remove,
                                          size: 11,
                                          color: AppColors.TertiaryGreen,
                                        ),
                                      ),

                                      // Count Display
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        // child: Text(
                                        //   '${count.value}',
                                        //   style: const TextStyle(
                                        //     fontSize: 16,
                                        //     fontWeight: FontWeight.bold,
                                        //   ),
                                        // ),
                                        child: HeadText(
                                          text: '${count.value}',
                                          textSize: 10,
                                          textColor: AppColors.TertiaryGreen,
                                          textWeight: FontWeight.w700,
                                        ),
                                      ),

                                      // Increment Button
                                      InkWell(
                                        onTap: () {
                                          count.value++;
                                        },
                                        child: Icon(
                                          size: 11,
                                          Icons.add,
                                          color: AppColors.TertiaryGreen,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : InkWell(
                                  onTap: () {
                                    count.value =
                                        1; // Initialize count and switch to row layout
                                    widget
                                        .add(); // Call the add function if provided
                                  },
                                  child: Container(
                                    width: 50,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      color: AppColors.background,
                                      border: Border.all(
                                          color: AppColors.secondaryBlack),
                                    ),
                                    child: Center(
                                      child: HeadText(
                                        text: 'Add',
                                        textColor: AppColors.TertiaryGreen,
                                        textSize: 15,
                                        textWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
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
  }
}
