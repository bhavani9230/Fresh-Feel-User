import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/address_controller.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import 'package:vavfoods/controllers/orders_controller.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';
import 'package:vavfoods/routes/routes.dart';

class UserAddress extends StatefulWidget {
  const UserAddress({super.key});

  @override
  State<UserAddress> createState() => _UserAddressState();
}

class _UserAddressState extends State<UserAddress> {
  final addressController = Get.find<AddLocationController>();
  final cartController = Get.find<CartControllerForCartScreen>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    addressController.fetchUserAddresses(Globals.userId!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: HeadText(
          text: 'Addresses',
          textSize: 20,
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios,
              color: AppColors.primaryBlack, size: 26),
        ),
      ),
      body: Obx(
        () => Column(
          children: [
            Expanded(
              child: Container(
                height: MediaQuery.of(context).size.height,
                child: ListView.builder(
                  itemCount: addressController.userAddresses.length,
                  itemBuilder: (context, index) {
                    final address = addressController.userAddresses[index];

                    // Check if address is selected to display in subtitle
                    // bool isSelected =
                    //     addressController.selectedAddresses.contains(address);

                    // return ListTile(
                    //
                    //   title: Text("Country: ${address.country}"),
                    //   subtitle: Text("Pincode: ${address.zipCode}"),
                    //   trailing: HeadText(
                    //     text: "Select",
                    //     textColor: AppColors.primaryGreen,
                    //   ),
                    //   onTap: () {
                    //     final addres =
                    //         "${address.country}, ${address.state}, ${address.district}, ${address.city}, ${address.street}, ${address.landmark}, ${address.platNo}, ${address.zipCode}, ${address.contactNo}";
                    //
                    //     // Update selected address in OrdersController
                    //     cartController.updateSelectedAddress(addres);
                    //     cartController.addressId.value = address.id;
                    //
                    //     Get.back();
                    //   },
                    // );
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: GestureDetector(
                        onTap: () async {
                          final addres = address.landmark == '' ||
                                  address.landmark == null
                              ? "${address.platNo}, ${address.street}, ${address.city}, ${address.state}, ${address.zipCode}, ${address.contactNo}"
                              : "${address.platNo}, ${address.landmark}, ${address.street}, ${address.city}, ${address.state}, ${address.zipCode}, ${address.contactNo}";

                          // Update selected address in OrdersController
                          cartController.updateSelectedAddress(addres);
                          cartController.selectedAddresszipCode.value =
                              address.zipCode;

                          cartController.addressId.value = address.id;

                          Navigator.pop(context);
                        },
                        child: Card(
                          color: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                  color: AppColors.primaryGreen, width: 0.7)),
                          margin: EdgeInsets.symmetric(vertical: 8.0),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      _getIconForLabel(address.location.name),
                                      color: AppColors.secondaryBlack,
                                    ),
                                    SizedBox(width: 8),
                                    HeadText(
                                      text: address.location.name,
                                      textWeight: FontWeight.w600,
                                      textColor: AppColors.primaryBlack,
                                      textSize: 15.0,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                HeadText(
                                  text: [
                                    '${address.platNo}',
                                    '${address.landmark?.isNotEmpty == true ? address.landmark : ''}',
                                    '${address.street}',
                                    '${address.city}',
                                    '${address.state} - ${address.zipCode}',
                                  ]
                                      .where((field) => field.isNotEmpty)
                                      .join(', '),
                                  textSize: 14,
                                  isTextOverflow: false,
                                ),
                                // HeadText(
                                //   text:
                                //       '${address.platNo},${address.landmark}, ${address.street}, ${address.city}, ${address.state}, ${address.zipCode}',
                                //   textSize: 14,
                                //   isTextOverflow: false,
                                // ),
                                SizedBox(height: 10),
                                HeadText(
                                  text: 'Phone Number:${address.contactNo}',
                                  textSize: 15,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 18.0, right: 8),
        child: FloatingActionButton(
          onPressed: () {
            Get.toNamed(Routes.addAddress);
          },
          backgroundColor: AppColors.primaryGreen,
          shape: CircleBorder(),
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  IconData _getIconForLabel(String label) {
    switch (label) {
      case 'home':
        return Icons.home;
      case 'work':
        return Icons.work;
      default:
        return Icons.location_on;
    }
  }
}
