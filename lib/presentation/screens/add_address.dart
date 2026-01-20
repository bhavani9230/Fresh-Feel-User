import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../constants/app_colors.dart';
import '../../controllers/address_controller.dart';
import '../../data/models/user_address_model.dart';
import '../../globals/globals.dart';
import '../../routes/routes.dart';
import '../widgets/inkwell_button.dart';
import '../widgets/mytext.dart';
import '../widgets/textfield.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreen();
}

class _AddAddressScreen extends State<AddAddressScreen> {
  final AddLocationController controller = Get.find<AddLocationController>();
  AddressLocation selectedLocation = AddressLocation.Home;

  @override
  void initState() {
    super.initState();
    controller.clearData();
    controller.fetchUserAddresses(Globals.userId!);
  }

  @override
  void dispose() {
    super.dispose();
    // controller.isCountryValid = true.obs;
    controller.isStateValid = true.obs;
    // controller.isDistrictValid = true.obs;
    controller.isCityValid = true.obs;
    controller.isStreetValid = true.obs;
    controller.isPincodeValid = true.obs;
    controller.islandmarkValid = true.obs;
    controller.isplatValid = true.obs;
    controller.isContactValid = true.obs;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.background,
        title: HeadText(
          text: "Add Address",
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
          icon: Icon(Icons.arrow_back_ios, size: 26),
        ),
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.stateFocusNode,
                      controller: controller.stateController,
                      onChanged: controller.validateState,
                      decoration: InputDecoration(
                        labelText: "State",
                        hintText: "Please Enter Your State",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.isStateValid.value
                            ? null
                            : "Please enter a valid State",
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.cityFocusNode,
                      controller: controller.cityController,
                      onChanged: controller.validateCity,
                      decoration: InputDecoration(
                        labelText: "City",
                        hintText: "Please Enter Your City",
                        // prefixIcon: Icon(Icons.location_city),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.isCityValid.value
                            ? null
                            : "Please enter a valid City",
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.pincodeFocusNode,
                      controller: controller.pincodeController,
                      keyboardType: TextInputType.number,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context)
                            .requestFocus(controller.pincodeFocusNode);
                      },
                      onChanged: controller.validatePincode,
                      decoration: InputDecoration(
                        labelText: "Pincode",
                        hintText: "Please Enter Your Pincode",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.isPincodeValid.value
                            ? null
                            : "Please give a valid Pincode",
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.streetFocusNode,
                      controller: controller.streetController,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context)
                            .requestFocus(controller.streetFocusNode);
                      },
                      onChanged: controller.validateStreet,
                      decoration: InputDecoration(
                        labelText: "Area",
                        hintText: "Please Enter Your Area",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.isStreetValid.value
                            ? null
                            : "Please give a valid Area",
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.platFocusNode,
                      controller: controller.platController,
                      onChanged: controller.validatePlatNo,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context)
                            .requestFocus(controller.streetFocusNode);
                      },
                      decoration: InputDecoration(
                        labelText: 'Plat No',
                        hintText: 'please Enter Your Plat No',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.isplatValid.value
                            ? null
                            : "Please give valid plaNo",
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.landmarkFocusNode,
                      controller: controller.landmarkController,
                      onChanged: controller.validateLandmark,
                      decoration: InputDecoration(
                        labelText: 'LandMark',
                        hintText: 'Please Enter Your LandMark',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.islandmarkValid.value
                            ? null
                            : "Please give valid LandMark",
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
                          borderSide: BorderSide(color: AppColors.primaryBlack),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.primaryBlack, width: 2.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: AppColors.redColor, width: 2.0),
                        ),
                      ),
                    ),
                    child: TextFormField(
                      focusNode: controller.contactFocusNode,
                      controller: controller.contactNo,
                      keyboardType: TextInputType.number,
                      maxLength: 10,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: controller.validateContactNo,
                      decoration: InputDecoration(
                        labelText: "Contact No",
                        hintText: "Enter your Contact No",

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: controller.isContactValid.value
                            ? null
                            : "Please provide a valid Contact No",
                        counterText: "", // Hides the default counter text
                      ),
                    ),
                  ),

                 
                  // Remaining fields follow the same structure...
                  const SizedBox(height: 16),
                  Center(
                    child: InkWellButton(
                      text: "Add Address",
                      onPressed: () {
                        controller.AddAddress(selectedLocation);
                      },
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        // controller.isCountryValid.value = true;
                        controller.isStateValid.value = true;
                        controller.isCityValid.value = true;
                        controller.isStreetValid.value = true;
                        controller.isPincodeValid.value = true;
                        controller.islandmarkValid.value = true;
                        controller.isplatValid.value = true;
                        controller.isContactValid.value = true;
                        controller.fetchCurrentLocation();
                        controller.isLoading.value
                            ? const CupertinoActivityIndicator()
                            : controller.fetchCurrentLocation();
                      },
                      child: HeadText(
                        text: 'Detect Current Location',
                        textSize: 18,
                        textColor: AppColors.primaryGreen,
                        textWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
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
  }
}
