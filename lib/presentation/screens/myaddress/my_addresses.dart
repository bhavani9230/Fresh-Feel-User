import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

import '../../../controllers/address_controller.dart';
import '../../../routes/routes.dart';
import '../../widgets/delete_address_alert_box.dart';
import '../../widgets/edit_address.dart';

//
// class MyAddresses extends StatelessWidget {
//   final List<Map<String, String>> addresses = [
//     {
//       'label': 'Home',
//       'address':
//           '217/1b Balaji Road, Thyagarajanagar, Bengaluru, Karnataka 560028, India',
//       'phone': '123'
//     },
//     {
//       'label': 'Work',
//       'address':
//           'Vijayawada Railway Station, Vijayawada Junction, Hanumanpet, Vijayawada, Andhra Pradesh, India',
//       'phone': '123'
//     },
//     {
//       'label': 'Other',
//       'address':
//           'Shree Ganesh Pg, Industrial Area, Stage 2, Btm Layout, Bengaluru, Karnataka, India',
//       'phone': '123'
//     },
//   ];
//   final AddLocationController addLocationController =
//       Get.find<AddLocationController>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         leading: IconButton(
//             onPressed: () {
//               Get.back();
//             },
//             icon: Icon(
//               Icons.arrow_back,
//               color: AppColors.primaryBlack,
//               size: 20,
//             )),
//         title: HeadText(
//           text: 'ADDRESSES',
//           textWeight: FontWeight.w600,
//           textColor: AppColors.primaryBlack,
//           textSize: 15.0,
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             TextField(
//               decoration: InputDecoration(
//                 labelText: 'Search your saved addresses',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: addresses.length,
//                 itemBuilder: (context, index) {
//                   final address = addresses[index];
//                   return Card(
//                     color: AppColors.background,
//                     margin: EdgeInsets.symmetric(vertical: 8.0),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Icon(
//                                 _getIconForLabel(address['label']!),
//                                 color: AppColors.secondaryBlack,
//                               ),
//                               SizedBox(width: 8),
//                               HeadText(
//                                 text: address['label']!,
//                                 textWeight: FontWeight.w600,
//                                 textColor: AppColors.primaryBlack,
//                                 textSize: 15.0,
//                               ),
//                             ],
//                           ),
//                           SizedBox(height: 10),
//                           Text(
//                             address['address']!,
//                             style: TextStyle(fontSize: 13),
//                           ),
//                           SizedBox(height: 10),
//                           Text(
//                             'Phone number: ${address['phone']}',
//                             style: TextStyle(fontSize: 13),
//                           ),
//                           SizedBox(height: 10),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               TextButton(
//                                 onPressed: () {},
//                                 child: HeadText(
//                                   text: 'EDIT',
//                                   textWeight: FontWeight.w600,
//                                   textColor: AppColors.primaryGreen,
//                                   textSize: 15.0,
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: () {},
//                                 child: HeadText(
//                                   text: 'DELETE',
//                                   textWeight: FontWeight.w600,
//                                   textColor: AppColors.primaryGreen,
//                                   textSize: 15.0,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   shape: RoundedRectangleBorder(
//                     borderRadius:
//                         BorderRadius.circular(0), // Adjust the radius as needed
//                     // Customize border color and width
//                   ),
//                   padding: EdgeInsets.symmetric(
//                     horizontal: MediaQuery.of(context).size.width * 0.25,
//                     vertical: 16,
//                   )),
//               child: HeadText(
//                 text: 'ADD NEW ADDRESS',
//                 textColor: AppColors.primaryBlack,
//                 textWeight: FontWeight.w600,
//                 textSize: 15,
//               ),
//             ),
//             // ElevatedButton(
//             //   onPressed: () {
//             //     // Add your onPressed code here!
//             //   },
//             //   style: ElevatedButton.styleFrom(
//             //     shape: RoundedRectangleBorder(
//             //       borderRadius:
//             //           BorderRadius.circular(0), // Adjust the radius as needed
//             //       side: BorderSide(
//             //           color: Colors.blue,
//             //           width: 2), // Customize border color and width
//             //     ),
//             //     elevation: 5, // Optional: adjust the elevation
//             //     backgroundColor: Colors.blueAccent, // Button color
//             //   ),
//             //   child: Text(
//             //     'Custom Button',
//             //     style: TextStyle(color: Colors.white), // Text color
//             //   ),
//             // )
//           ],
//         ),
//       ),
//     );
//   }
//
//   IconData _getIconForLabel(String label) {
//     switch (label.toLowerCase()) {
//       case 'home':
//         return Icons.home_outlined;
//       case 'work':
//         return Icons.work_outline;
//       default:
//         return Icons.location_on_outlined;
//     }
//   }
// }
class MyAddresses extends StatelessWidget {
  final AddLocationController addLocationController =
      Get.find<AddLocationController>();

  @override
  Widget build(BuildContext context) {
    if (Globals.userId != null) {
      addLocationController.fetchUserAddresses(Globals.userId!);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.background,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios,
              color: AppColors.primaryBlack, size: 25),
        ),
        title: HeadText(
          text: 'My Addresses',
          textWeight: FontWeight.w600,
          textColor: AppColors.primaryBlack,
          textSize: 20.0,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GestureDetector(
            //   onTap: () {
            //     Get.toNamed(Routes.addAddress);
            //   },
            //   child: Row(
            //     children: [
            //       Icon(
            //         Icons.add,
            //         color: AppColors.primaryGreen,
            //       ),
            //       SizedBox(
            //         width: 8.0,
            //       ),
            //       HeadText(
            //         text: 'Add new address',
            //         textSize: 18,
            //         textColor: AppColors.primaryGreen,
            //         textWeight: FontWeight.w700,
            //       ),
            //     ],
            //   ),
            // ),
            // SizedBox(
            //   height: 15,
            // ),
            // const Divider(),
            // SizedBox(
            //   height: 15,
            // ),
            HeadText(
              text: 'Saved Addresses',
              textSize: 18,
              textWeight: FontWeight.w500,
              textColor: AppColors.primaryBlack,
            ),

            SizedBox(
              height: 20,
            ),
            // SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (addLocationController.userAddresses.isEmpty) {
                  return Center(child: Text("No addresses found"));
                }
                return ListView.builder(
                  itemCount: addLocationController.userAddresses.length,
                  itemBuilder: (context, index) {
                    final address = addLocationController.userAddresses[index];
                    return Padding(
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
                                text: '${address.location.name}',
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
                            ].where((field) => field.isNotEmpty).join(', '),
                            textSize: 14,
                            isTextOverflow: false,
                          ),
                          SizedBox(height: 10),
                          HeadText(
                            text: 'Phone Number:${address.contactNo}',
                            textSize: 15,
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              TextButton(
                                // onPressed: () {
                                //   Get.toNamed(Routes.editAddress,
                                //       arguments: addLocationController
                                //           .userAddresses[index]);
                                //
                                //   // Add edit functionality here
                                // },
                                onPressed: () {
                                  Get.toNamed(
                                    Routes.editAddress,
                                    arguments:
                                        address, // Pass the current address object
                                  )?.then((_) {
                                    // Refresh the address list after editing
                                    addLocationController
                                        .fetchUserAddresses(Globals.userId!);
                                  });
                                },
                                child: HeadText(
                                  text: 'EDIT',
                                  textWeight: FontWeight.w600,
                                  textColor: AppColors.primaryGreen,
                                  textSize: 15.0,
                                ),
                              ),
                              // TextButton(
                              //   onPressed: () async {
                              //     // Call the delete dialog and execute deletion
                              //     await showConfirmDeleteDialog(context,
                              //         () async {
                              //       try {
                              //         // Perform deletion operation
                              //         await addLocationController
                              //             .deleteAddresses(
                              //           Globals.userId!,
                              //           addLocationController
                              //               .userAddresses[index].id,
                              //         );
                              //
                              //         // Fetch updated addresses
                              //         await addLocationController
                              //             .fetchUserAddresses(Globals.userId!);
                              //
                              //         // Show Cherry Toast message after deletion is confirmed
                              //         CherryToast.success(
                              //           title: Text('Address Deleted'),
                              //           description: Text(
                              //               'The address was successfully deleted.'),
                              //           animationDuration:
                              //               Duration(milliseconds: 500),
                              //           toastDuration: Duration(seconds: 2),
                              //         ).show(context);
                              //       } catch (e) {
                              //         // Handle any errors during deletion
                              //         CherryToast.error(
                              //           title: Text('Error'),
                              //           description: Text(
                              //               'Something went wrong. Please try again.'),
                              //           animationDuration:
                              //               Duration(milliseconds: 500),
                              //           toastDuration: Duration(seconds: 2),
                              //         ).show(context);
                              //       }
                              //     });
                              //   },
                              //   child: HeadText(
                              //     text: 'DELETE',
                              //     textWeight: FontWeight.w600,
                              //     textColor: AppColors.primaryGreen,
                              //     textSize: 15.0,
                              //   ),
                              // )

                              TextButton(
                                onPressed: () {
                                  showConfirmDeleteDialog(context, () async {
                                    // Add delete functionality here
                                    await addLocationController.deleteAddresses(
                                      Globals.userId!,
                                      addLocationController
                                          .userAddresses[index].id,
                                    );
                                    await addLocationController
                                        .fetchUserAddresses(Globals.userId!);
                                  });
                                },
                                child: HeadText(
                                  text: 'DELETE',
                                  textWeight: FontWeight.w600,
                                  textColor: AppColors.primaryGreen,
                                  textSize: 15.0,
                                ),
                              ),
                            ],
                          ),
                          Divider(),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
            // SizedBox(height: 10),
            // ElevatedButton(
            //   onPressed: () {
            //     // Add new address functionality here
            //   },
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.green,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(0),
            //     ),
            //     padding: EdgeInsets.symmetric(
            //       horizontal: MediaQuery.of(context).size.width * 0.25,
            //       vertical: 16,
            //     ),
            //   ),
            //   child: HeadText(
            //     text: 'ADD NEW ADDRESS',
            //     textColor: AppColors.primaryBlack,
            //     textWeight: FontWeight.w600,
            //     textSize: 15,
            //   ),
            // ),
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
