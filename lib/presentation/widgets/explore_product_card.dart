import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';

import 'mytext.dart';

class ExploreProductsCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String price;
  final String originalPrice;
  final String discount;
  final String availability;
  final VoidCallback add;
  final VoidCallback cardOnTap;

  const ExploreProductsCard({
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
    return Container(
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
                      onTap: cardOnTap,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          imageUrl: imageUrl,
                          height: 40,
                          width: 80,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              HeadText(
                text: name,
                textColor: AppColors.primaryBlack,
                textSize: 14,
              ),
                     
              // HeadText(
              //   text: availability,
              //   textColor: AppColors.secondaryBlack,
              //   textWeight: FontWeight.w500,
              //   textSize: 8,
              // ),
              //  HeadText(
              //   text: quantity,
              //   textColor: AppColors.secondaryBlack,
              //   textWeight: FontWeight.w500,
              //   textSize: 8,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeadText(
                        text: price,
                        textColor: AppColors.TertiaryGreen,
                        textSize: 12,
                        textWeight: FontWeight.w600,
                      ),
                      Text(
                        originalPrice,
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: add,
                    child: HeadText(
                      text: "ADD",
                      textColor: AppColors.background,
                      textWeight: FontWeight.w500,
                      textSize: 10,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      minimumSize: Size(10, 8),
                    ),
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
