import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';

class CartBottomBar extends StatelessWidget {
  final int cartQuantity;
  final String cartId;
  final double cartItemPrice;
  final String imageUrl;
  final Future<void> Function() onTap;
  final RxBool isLoading = false.obs; // Loading state

  CartBottomBar({
    super.key,
    required this.cartId,
    required this.cartQuantity,
    required this.cartItemPrice,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.07,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(25),
          topLeft: Radius.circular(16),
        ),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      placeholder: (context, url) => SizedBox(
                        height: 75,
                        width: 75,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 75,
                        width: 75,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.error,
                          color: Colors.red,
                          size: 35,
                        ),
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Text(
                '$cartQuantity',
                style: const TextStyle(color: Colors.black, fontSize: 18),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.0),
                child: Text('|',
                    style: TextStyle(color: Colors.black, fontSize: 24)),
              ),
              Text(
                '₹ ${cartQuantity * cartItemPrice}',
                style: const TextStyle(color: Colors.black, fontSize: 18),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Obx(() {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: isLoading.value
                    ? null
                    : () async {
                        isLoading.value = true; // Start loading
                        try {
                          await onTap(); // Call the onTap callback
                        } catch (e) {
                          debugPrint('Error: $e');
                        } finally {
                          isLoading.value = false; // Stop loading
                        }
                      },
                child: isLoading.value
                    ? const CupertinoActivityIndicator() // Show loading indicator
                    : const Text(
                        'Go to Cart',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
