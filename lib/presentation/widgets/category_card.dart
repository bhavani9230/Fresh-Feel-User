import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vavfoods/constants/responsive.dart';
import 'package:vavfoods/controllers/home_controller.dart';
import 'package:vavfoods/data/models/category_model.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/routes/routes.dart';

import '../../constants/app_colors.dart';

class CategoryCard extends StatefulWidget {
  final CategoryModel? category;

  const CategoryCard({
    required this.category,
    Key? key,
  }) : super(key: key);

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  final productController = Get.find<ProductController>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4.0),
      child: SizedBox(
        height: 150,
        width: 128,
        child: GestureDetector(
          onTap: () async {
            if (widget.category?.categoryId != null) {
              await productController
                  .fetchProductsByCategory(widget.category!.categoryId);
              Get.toNamed(Routes.categoryproducts, arguments: widget.category);
            } else {
              // Handle the case when categoryId is null (e.g., show a message or do nothing)
              // print('Category ID is null, cannot fetch products.');
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: Responsive.isDesktop(context) ||
                          Responsive.isDesktopLarge(context)
                      ? 140
                      : Responsive.isMobile(context) ||
                              Responsive.isMobileLarge(context)
                          ? 100
                          : Responsive.isTablet(context)
                              ? 100
                              : 120,
                  child: CachedNetworkImage(
                    imageUrl: widget.category?.categoryImg ?? '',
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: Responsive.isDesktop(context) ||
                                Responsive.isDesktopLarge(context)
                            ? 220
                            : Responsive.isMobile(context) ||
                                    Responsive.isMobileLarge(context)
                                ? 80
                                : Responsive.isTablet(context)
                                    ? 180
                                    : 200,
                        width: Responsive.isDesktop(context) ||
                                Responsive.isDesktopLarge(context)
                            ? 220
                            : Responsive.isMobile(context) ||
                                    Responsive.isMobileLarge(context)
                                ? 100
                                : Responsive.isTablet(context)
                                    ? 180
                                    : 200,
                        color: Colors.grey[300],
                      ),
                    ),
                    height: Responsive.isDesktop(context) ||
                            Responsive.isDesktopLarge(context)
                        ? 220
                        : Responsive.isMobile(context) ||
                                Responsive.isMobileLarge(context)
                            ? 80
                            : Responsive.isTablet(context)
                                ? 180
                                : 200,
                    width: Responsive.isDesktop(context) ||
                            Responsive.isDesktopLarge(context)
                        ? 220
                        : Responsive.isMobile(context) ||
                                Responsive.isMobileLarge(context)
                            ? 100
                            : Responsive.isTablet(context)
                                ? 180
                                : 200,
                  ),
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Flexible(
                  child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: HeadText(
                  text: widget.category?.categoryName ?? '',
                  textSize: 14,
                  textWeight: FontWeight.w600,
                  textColor: AppColors.primaryBlack,
                  isTextOverflow: false,
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
