import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';

import '../../constants/app_colors.dart';
import '../../controllers/address_controller.dart';
import '../../data/models/user_address_model.dart';
import '../../routes/routes.dart';
import '../widgets/inkwell_button.dart';
import '../widgets/mytext.dart';
import '../widgets/textfield.dart';

class EditAddress extends StatefulWidget {
  const EditAddress({super.key});

  @override
  State<EditAddress> createState() => _EditAddress();
}

class _EditAddress extends State<EditAddress> {
  final AddLocationController controller = Get.find<AddLocationController>();
  AddressLocation selectedLocation = AddressLocation.Home;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // controller.isCountryValid = true.obs;
    controller.isStateValid = true.obs;
    // controller.isDistrictValid = true.obs;
    controller.isPincodeValid = true.obs;
    controller.isCityValid = true.obs;
    controller.isStreetValid = true.obs;
    controller.islandmarkValid = true.obs;
    controller.isplatValid = true.obs;
    controller.isContactValid = true.obs;
    controller.clearData();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    // controller.isCountryValid = true.obs;
    controller.isStateValid = true.obs;
    // controller.isDistrictValid = true.obs;
    controller.isPincodeValid = true.obs;
    controller.isCityValid = true.obs;
    controller.isStreetValid = true.obs;
    controller.islandmarkValid = true.obs;
    controller.isplatValid = true.obs;
    controller.isContactValid = true.obs;
  }

  @override
  Widget build(BuildContext context) {
    final UserAddressModel address = Get.arguments as UserAddressModel;
    selectedLocation = address.location;
    // Initialize the text controllers with the values from the address
    // controller.countryController.text = address.country;
    controller.stateController.text = address.state;
    // controller.districtController.text = address.district;
    controller.cityController.text = address.city;
    controller.pincodeController.text = address.zipCode;
    controller.streetController.text = address.street;
    controller.platController.text = address.platNo;
    controller.landmarkController.text = address.landmark ?? '';
    controller.contactNo.text = address.contactNo;
    selectedLocation = address.location;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: HeadText(
          text: "Edit Address",
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
          textSize: 18,
        ),
        centerTitle: true,
        leading: IconButton(
            color: AppColors.primaryBlack,
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: 26,
            )),
      ),
      body: Obx(
        () => SafeArea(
          child: SingleChildScrollView(
            // Ensure that the content can be scrolled when the keyboard appears
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: controller.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DropdownButtonFormField<AddressLocation>(
                        value: selectedLocation,
                        onChanged: (AddressLocation? newValue) {
                          setState(() {
                            selectedLocation = newValue!;
                          });
                        },
                        items: AddressLocation.values
                            .map((AddressLocation location) {
                          return DropdownMenuItem<AddressLocation>(
                            value: location,
                            child: Text(location.name),
                          );
                        }).toList(),
                        decoration: InputDecoration(
                          hintText: "Select Location",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                    // Theme(
                    //   data: Theme.of(context).copyWith(
                    //     inputDecorationTheme: InputDecorationTheme(
                    //       labelStyle: TextStyle(color: AppColors.primaryGreen),
                    //       hintStyle: TextStyle(color: AppColors.primaryBlack),
                    //       enabledBorder: OutlineInputBorder(
                    //         borderRadius: BorderRadius.circular(12),
                    //         borderSide:
                    //             BorderSide(color: AppColors.primaryBlack),
                    //       ),
                    //       focusedBorder: OutlineInputBorder(
                    //         borderRadius: BorderRadius.circular(12),
                    //         borderSide: BorderSide(
                    //             color: AppColors.primaryBlack, width: 2.0),
                    //       ),
                    //       errorBorder: OutlineInputBorder(
                    //         borderRadius: BorderRadius.circular(12),
                    //         borderSide: BorderSide(
                    //             color: AppColors.redColor, width: 2.0),
                    //       ),
                    //       focusedErrorBorder: OutlineInputBorder(
                    //         borderRadius: BorderRadius.circular(12),
                    //         borderSide: BorderSide(
                    //             color: AppColors.redColor, width: 2.0),
                    //       ),
                    //     ),
                    //   ),
                    //   child: TextFormField(
                    //     focusNode: controller.countryFocusNode,
                    //     onFieldSubmitted: (value) {
                    //       // You can ignore 'value' if you don't need it
                    //       FocusScope.of(context)
                    //           .requestFocus(controller.countryFocusNode);
                    //     },
                    //     decoration: InputDecoration(
                    //       labelText: 'Country',
                    //       hintText: 'Please Enter Your Country',
                    //       errorText: controller.isCountryValid.value
                    //           ? null
                    //           : "Please give valid country",
                    //       border: OutlineInputBorder(
                    //         borderRadius: BorderRadius.circular(12),
                    //       ),
                    //     ),
                    //     controller: controller.countryController,
                    //     onChanged: controller.validateCountry,
                    //   ),
                    // ),
                    SizedBox(
                      height: 15,
                    ),
                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.stateFocusNode,
                        onFieldSubmitted: (value) {
                          // You can ignore 'value' if you don't need it
                          FocusScope.of(context)
                              .requestFocus(controller.stateFocusNode);
                        },
                        decoration: InputDecoration(
                          labelText: 'State',
                          hintText: 'Please Enter Your State',
                          errorText: controller.isStateValid.value
                              ? null
                              : "Please give valid state",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        controller: controller.stateController,
                        onChanged: controller.validateState,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.cityFocusNode,
                        onFieldSubmitted: (value) {
                          // You can ignore 'value' if you don't need it
                          FocusScope.of(context)
                              .requestFocus(controller.cityFocusNode);
                        },
                        decoration: InputDecoration(
                          labelText: 'City',
                          hintText: 'Please Enter Your City',
                          errorText: controller.isCityValid.value
                              ? null
                              : "Please give valid City",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        controller: controller.cityController,
                        onChanged: controller.validateCity,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.pincodeFocusNode,
                        onFieldSubmitted: (value) {
                          // You can ignore 'value' if you don't need it
                          FocusScope.of(context)
                              .requestFocus(controller.pincodeFocusNode);
                        },
                        decoration: InputDecoration(
                          labelText: 'Pincode',
                          hintText: 'Please Enter Your pincode',
                          errorText: controller.isPincodeValid.value
                              ? null
                              : "Please give valid pincode",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        controller: controller.pincodeController,
                        onChanged: controller.validatePincode,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.streetFocusNode,
                        onFieldSubmitted: (value) {
                          // You can ignore 'value' if you don't need it
                          FocusScope.of(context)
                              .requestFocus(controller.streetFocusNode);
                        },
                        decoration: InputDecoration(
                          labelText: 'Area',
                          hintText: 'Please Enter Your Area',
                          errorText: controller.isStreetValid.value
                              ? null
                              : "Please give valid area",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        controller: controller.streetController,
                        onChanged: controller.validateStreet,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),

                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.platFocusNode,
                        controller: controller.platController,
                        onChanged: controller.validatePlatNo,
                        onFieldSubmitted: (value) {
                          FocusScope.of(context)
                              .requestFocus(controller.platFocusNode);
                        },
                        decoration: InputDecoration(
                          labelText: 'PlatNo',
                          hintText: 'Please Enter your plat No',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          errorText: controller.isplatValid.value
                              ? null
                              : "Please give valid plat No",
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.landmarkFocusNode,
                        controller: controller.landmarkController,
                        onChanged: controller.validateLandmark,
                        onFieldSubmitted: (value) {
                          FocusScope.of(context)
                              .requestFocus(controller.landmarkFocusNode);
                        },
                        decoration: InputDecoration(
                          labelText: 'LandMark',
                          hintText: 'please Enter Your landMark',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          errorText: controller.islandmarkValid.value
                              ? null
                              : "Please give valid Landmark",
                        ),
                      ),
                    ),
                    // CustomTextField(
                    //   focusNode: controller.platFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.platFocusNode),
                    //   controller: controller.platController,
                    //   hintText: 'PlatNo.',
                    //   onChanged: controller.validatePlatNo,
                    //   errorText: controller.isplatValid.value
                    //       ? null
                    //       : "Please give valid plaNo",
                    // ),
                    // CustomTextField(
                    //   focusNode: controller.landmarkFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.landmarkFocusNode),
                    //   controller: controller.landmarkController,
                    //   hintText: 'Landmark (Optional)',
                    //   onChanged: controller.validateLandmark,
                    //   errorText: controller.islandmarkValid.value
                    //       ? null
                    //       : "Please give valid Landmark",
                    // ),

                    SizedBox(
                      height: 15,
                    ),

                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: InputDecorationTheme(
                          labelStyle: TextStyle(color: AppColors.primaryGreen),
                          hintStyle: TextStyle(color: AppColors.primaryBlack),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: AppColors.primaryBlack),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.primaryBlack, width: 2.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: AppColors.redColor, width: 2.0),
                          ),
                        ),
                      ),
                      child: TextFormField(
                        focusNode: controller.contactFocusNode,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        controller: controller.contactNo,
                        maxLength: 10,
                        decoration: InputDecoration(
                          labelText: 'Contact No',
                          hintText: 'Please Enter Your Contact No',
                          errorText: controller.isContactValid.value
                              ? null
                              : "Please give valid ContactNo",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: controller.validateContactNo,
                      ),
                    ),

                    //
                    // CustomTextField(
                    //   focusNode: controller.countryFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.countryFocusNode),
                    //   hintText: 'Country',
                    //   controller: controller.countryController,
                    //   onChanged: controller.validateCountry,
                    //   errorText: controller.isCountryValid.value
                    //       ? null
                    //       : "Please give valid country",
                    // ),
                    // CustomTextField(
                    //   focusNode: controller.stateFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.stateFocusNode),
                    //   controller: controller.stateController,
                    //   hintText: 'State',
                    //   onChanged: controller.validateState,
                    //   errorText: controller.isStateValid.value
                    //       ? null
                    //       : "Please give valid state",
                    // ),
                    // CustomTextField(
                    //   focusNode: controller.cityFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.cityFocusNode),
                    //   controller: controller.cityController,
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return "City is required";
                    //     }
                    //     return null;
                    //   },
                    //   hintText: 'City',
                    //   onChanged: controller.validateCity,
                    //   errorText: controller.isCityValid.value
                    //       ? null
                    //       : "Please give a valid City",
                    // ),
                    // CustomTextField(
                    //   focusNode: controller.pincodeFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.pincodeFocusNode),
                    //   controller: controller.pincodeController,
                    //   hintText: 'Pincode',
                    //   textInputType: TextInputType.number,
                    //   onChanged: controller.validatePincode,
                    //   errorText: controller.isPincodeValid.value
                    //       ? null
                    //       : "Please give valid pincode",
                    // ),
                    // CustomTextField(
                    //   focusNode: controller.streetFocusNode,
                    //   onFieldSubmitted: () => FocusScope.of(context)
                    //       .requestFocus(controller.streetFocusNode),
                    //   controller: controller.streetController,
                    //   hintText: 'Area',
                    //   onChanged: controller.validateStreet,
                    //   errorText: controller.isStreetValid.value
                    //       ? null
                    //       : "Please give valid Area",
                    // ),
                    // CustomTextField(
                    //   focusNode: controller.contactFocusNode,
                    //   textInputType: TextInputType.number,
                    //   inputFormatter: [FilteringTextInputFormatter.digitsOnly],
                    //   controller: controller.contactNo,
                    //   maxlength: 10,
                    //   hintText: 'ContactNo',
                    //   onChanged: controller.validateContactNo,
                    //   errorText: controller.isContactValid.value
                    //       ? null
                    //       : "Please give valid ContactNo",
                    // ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Center(
                          child: InkWellButton(
                        text: "Edit Address",
                        onPressed: () {
                          // Validate the form before proceeding with the update
                          if (
                            // controller.isCountryValid.value &&
                              controller.isStateValid.value &&
                              // controller.isDistrictValid.value &&
                              controller.isCityValid.value &&
                              controller.isPincodeValid.value &&
                              controller.isStreetValid.value &&
                              controller.isplatValid.value &&
                              controller.islandmarkValid.value &&
                              controller.isContactValid.value) {
                            // If all fields are valid, proceed with the update
                            UserAddressModel updatedAddress = UserAddressModel(
                              id: address.id,
                              // country:
                              //     controller.countryController.text.isNotEmpty
                              //         ? controller.countryController.text
                              //         : address.country,
                              state: controller.stateController.text.isNotEmpty
                                  ? controller.stateController.text
                                  : address.state,
                              // district:
                              // controller.districtController.text.isNotEmpty
                              //     ? controller.districtController.text
                              //     : address.district,
                              city: controller.cityController.text.isNotEmpty
                                  ? controller.cityController.text
                                  : address.city,
                              zipCode:
                                  controller.pincodeController.text.isNotEmpty
                                      ? controller.pincodeController.text
                                      : address.zipCode,
                              street:
                                  controller.streetController.text.isNotEmpty
                                      ? controller.streetController.text
                                      : address.street,
                              platNo: controller.platController.text.isNotEmpty
                                  ? controller.platController.text
                                  : address.platNo,
                              landmark:
                                  controller.landmarkController.text.isNotEmpty
                                      ? controller.landmarkController.text
                                      : address.landmark,
                              contactNo: controller.contactNo.text.isNotEmpty
                                  ? controller.contactNo.text
                                  : address.contactNo,
                              location: selectedLocation,
                            );

                            // Call the update method from the controller
                            controller.updateAddresses(
                                updatedAddress, Globals.userId!);

                            // Refresh the user addresses after the update
                            controller.fetchUserAddresses(Globals.userId!);

                            // Navigate back after successful update
                            // Navigator.pop(context);
                          } else {
                            // If validation fails, show an error message
                            CustomToast.showError(
                                'All fields must be valid before updating the address.');
                          }
                        },
                      )),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
