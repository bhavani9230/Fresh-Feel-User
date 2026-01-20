import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import 'package:vavfoods/data/models/user_address_model.dart';
import 'package:vavfoods/data/repositories/firebase_auth_repo.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/globals/globals.dart';
import 'package:vavfoods/presentation/screens/maintab_screen.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';
import 'package:vavfoods/routes/routes.dart';

import '../presentation/screens/myaddress/service_bottomsheet.dart';

class AddLocationController extends GetxController {
  final ProductRepository productRepository;
  final FirebaseAuthRepo authrepo;
  final CartController cartController;

  final cartControllerr = Get.find<CartControllerForCartScreen>();
  AddLocationController(
      {required this.productRepository,
      required this.authrepo,
      required this.cartController});

  final formKey = GlobalKey<FormState>();
  // Observable list to store addresses
  var userAddresses = <UserAddressModel>[].obs;

  // Text controllers for the form fields
  // var cityController = TextEditingController();
  //
  // var pincodeController = TextEditingController();
  // var districtController = TextEditingController();
  // var stateController = TextEditingController();
  // var countryController = TextEditingController();
  // var streetController = TextEditingController();
  // var landmarkController = TextEditingController();
  // var platController = TextEditingController();
  // var contactNo = TextEditingController();

  // Observables to track validity of fields
  // var isCountryValid = true.obs;
  // var isStateValid = true.obs;
  // var isDistrictValid = true.obs;
  // var isPincodeValid = true.obs;
  // var isCityValid = true.obs;
  // var isStreetValid = true.obs;
  // var islandmarkValid = true.obs;
  // var isplatValid = true.obs;
  // var isContactValid = true.obs;

  // Form Validation Observables
  // RxBool isCountryValid = true.obs;
  RxBool isStateValid = true.obs;
  // RxBool isDistrictValid = true.obs;
  RxBool isCityValid = true.obs;
  RxBool isStreetValid = true.obs;
  RxBool isPincodeValid = true.obs;
  RxBool islandmarkValid = true.obs;
  RxBool isplatValid = true.obs;
  RxBool isContactValid = true.obs;
  var isLoading = false.obs;
  var selectedAddresses = <UserAddressModel>[].obs;

  // final countryController = TextEditingController();
  final stateController = TextEditingController();
  // final districtController = TextEditingController();
  final cityController = TextEditingController();
  final streetController = TextEditingController();
  final platController = TextEditingController();
  final pincodeController = TextEditingController();
  final landmarkController = TextEditingController();
  final contactNo = TextEditingController();
  // Validation methods

  // void validateCountry(String value) {
  //   isCountryValid.value =
  //       value.isNotEmpty && RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value);
  // }

  void validateState(String value) {
    isStateValid.value =
        value.isNotEmpty && RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value);
  }

  //
  // void validateDistrict(String value) {
  //   isDistrictValid.value =
  //       value.isNotEmpty && RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value);
  // }

  void validateCity(String value) {
    isCityValid.value =
        value.isNotEmpty && RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value);
  }

  void validatePincode(String value) {
    isPincodeValid.value = value.isNotEmpty &&
        RegExp(r'^\d{5,6}$').hasMatch(value); // Assuming 6-digit pincode
  }

  void validateStreet(String value) {
    isStreetValid.value = value.isNotEmpty &&
        RegExp(r'^[a-zA-Z0-9\s,./-]{3,100}$')
            .hasMatch(value); // Assuming 6-digit pincode
  }

  void validateLandmark(String value) {
    // islandmarkValid.value = value.isNotEmpty &&
    RegExp(r'^[a-zA-Z0-9\s,./-]{3,100}$')
        .hasMatch(value); // Assuming 6-digit pincode
  }

  void validatePlatNo(String value) {
    isplatValid.value = value.isNotEmpty &&
        RegExp(r'^[a-zA-Z0-9\s,./-]{3,20}$')
            .hasMatch(value); // Assuming 6-digit pincode
  }

  void validateContactNo(String value) {
    isContactValid.value = value.isNotEmpty &&
        RegExp(r'^\+?1?(\d{10}|\(\d{3}\)\s?\d{3}[-.\s]?\d{4})$')
            .hasMatch(value);
  }

  // void validateContactNo(String value) {
  //   isContactValid.value = value.isNotEmpty &&
  //       RegExp(r'^[6789][0-9]{9}$').hasMatch(value); // Assuming 6-digit pincode
  // }

  // Method to validate the entire form
  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  // Method to fetch current location and resolve address
  Future<void> fetchCurrentLocation() async {
    try {
      isLoading.value = true;
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception("Location services are disabled.");
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception("Location permissions are denied.");
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception("Location permissions are permanently denied.");
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Fetch address using geocoding
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        // Update controllers with location data
        // countryController.text = place.country ?? '';
        stateController.text = place.administrativeArea ?? '';
        // districtController.text = place.subAdministrativeArea ?? '';
        cityController.text = place.locality ?? '';
        streetController.text =
            '${place.street}, ${place.name},${place.subLocality}' ?? '';
        pincodeController.text = place.postalCode ?? '';
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void AddAddress(AddressLocation location) async {
    // Validate each field explicitly
    // validateCountry(countryController.text);
    validateState(stateController.text);
    // validateDistrict(districtController.text);
    validateCity(cityController.text);
    validatePincode(pincodeController.text);
    validateStreet(streetController.text);
    validatePlatNo(platController.text);
    validateLandmark(landmarkController.text);
    validateContactNo(contactNo.text);

    // Check overall form validity
    if (
        // !isCountryValid.value ||
        !isStateValid.value ||
            // !isDistrictValid.value ||
            !isCityValid.value ||
            !isPincodeValid.value ||
            !isStreetValid.value ||
            !isplatValid.value ||
            !isContactValid.value) {
      return;
    }

    // Proceed with adding the address if all fields are valid
    if (formKey.currentState!.validate()) {
      try {
        final newAddress =
            "${platController.text}, ${landmarkController.text}, ${streetController.text}, ${cityController.text}, ${stateController.text}, ${pincodeController.text}, ${contactNo.text}";

        final bool isAddressAdded = await productRepository.addAddress(
          pincodeController.text,
          // countryController.text,
          stateController.text,
          // districtController.text,
          cityController.text,
          streetController.text,
          platController.text,
          location,
          contactNo.text,
          landmarkController.text,
        );

        if (!isAddressAdded) {
          return; // Exit if address addition failed
        }

        cartController.updateSelectedAddress(newAddress);

        cityController.clear();
        // countryController.clear();
        pincodeController.clear();
        stateController.clear();
        // districtController.clear();
        landmarkController.clear();
        platController.clear();
        streetController.clear();
        contactNo.clear();
        //
        // Get.to(() => MainTabScreen(
        //       initialTab: 4,
        //     ));

        fetchUserAddresses(Globals.userId!);
        Get.back();
        CustomToast.showSuccess('Address added successfully!');
      } catch (e) {
        CustomToast.showError(
            'Sorry! Failed to add address. Please try again.');
      }
    }
  }

// Focus nodes for navigating between fields
  // final countryFocusNode = FocusNode();
  final stateFocusNode = FocusNode();
  // final districtFocusNode = FocusNode();
  final cityFocusNode = FocusNode();
  final pincodeFocusNode = FocusNode();
  final streetFocusNode = FocusNode();
  final platFocusNode = FocusNode();
  final landmarkFocusNode = FocusNode();
  final contactFocusNode = FocusNode();

  // Cleanup focus nodes and controllers
  @override
  void dispose() {
    // countryController.dispose();
    stateController.dispose();
    // districtController.dispose();
    cityController.dispose();
    pincodeController.dispose();
    streetController.dispose();
    platController.dispose();
    landmarkController.dispose();
    contactNo.dispose();
    // countryFocusNode.dispose();
    stateFocusNode.dispose();
    // districtFocusNode.dispose();
    cityFocusNode.dispose();
    pincodeFocusNode.dispose();
    streetFocusNode.dispose();
    platFocusNode.dispose();
    landmarkFocusNode.dispose();
    contactFocusNode.dispose();

    super.dispose();
  }

  // Fetch user addresses
  Future<void> fetchUserAddresses(String userId) async {
    try {
      List<UserAddressModel> addresses =
          await productRepository.fetchUserAddresses(userId);
      userAddresses.value = addresses;
      // print("Fetched ${addresses.length} addresses successfully");
    } catch (e) {
      // print("Error fetching addresses in controller: $e");
    }
  }

  // Observable to store the selected address

  // Select address and add to selected list

  void selectAddress(UserAddressModel address) async {
    selectedAddresses.clear();
    if (!selectedAddresses.contains(address)) {
      selectedAddresses.add(address);

      // Convert the address to JSON string and save to SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('selectedAddress', address.toJson());
      update();

      CustomToast.showSuccess("Address added");
    }
  }

  Future<void> loadSelectedAddress() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedAddress = prefs.getString('selectedAddress');

    if (savedAddress != null) {
      // Convert JSON string back to a Map and then to UserAddressModel
      Map<String, dynamic> addressMap = json.decode(savedAddress);
      UserAddressModel address = UserAddressModel.fromMap(addressMap);
      selectedAddresses.clear();
      selectedAddresses.add(address);
      update();
    }
  }

  // Future<void> deleteAddresses(String userId, String addressId) async {
  //   try {
  //     await productRepository.deleteUserAddress(addressId, userId);
  //     userAddresses.removeWhere((address) => address.id == addressId);
  //     if (cartController.selectedAddress.value ==
  //         "${userAddresses.firstWhere((address) => address.id == addressId).street}, ${userAddresses.firstWhere((address) => address.id == addressId).city}, ${userAddresses.firstWhere((address) => address.id == addressId).state}") {
  //       cartControllerr.clearSelectedAddress();
  //     }
  //     if (cartController.selectedAddress.value.isNotEmpty &&
  //         cartController.addressId.value == addressId) {
  //       cartController.clearData();
  //     }
  //   } catch (e) {
  //     print("Error deleting address: $e");
  //   }
  // }
  Future<void> deleteAddresses(String userId, String addressId) async {
    try {
      // Delete the address from the backend
      await productRepository.deleteUserAddress(addressId, userId);

      // Find and remove the address from the list
      userAddresses.removeWhere((address) => address.id == addressId);
      update(); // Update UI for the Address screen

      // If the deleted address was selected in the cart, clear it
      if (cartController.addressId.value == addressId) {
        cartControllerr.clearSelectedAddress();
      }
    } catch (e) {
      print("Error deleting address: $e");
    }
  }

  Future<void> updateAddresses(
      UserAddressModel addressModel, String userId) async {
    // Validate fields and show snackbar if validation fails
    // validateCountry(countryController.text);
    validateState(stateController.text);
    // validateDistrict(districtController.text);
    validateCity(cityController.text);
    validatePincode(pincodeController.text);
    validateStreet(streetController.text);
    validatePlatNo(platController.text);
    validateLandmark(landmarkController.text);
    validateContactNo(contactNo.text);

    if (
        // !isCountryValid.value ||
        !isStateValid.value ||
            // !isDistrictValid.value ||
            !isCityValid.value ||
            !isPincodeValid.value ||
            !isStreetValid.value ||
            !isplatValid.value ||
            !islandmarkValid.value ||
            !isContactValid.value) {
      // Early exit if validation fails
      return;
    }

    try {
      // Check if pincode is valid in service locations (from AddLocationController)
      print(
          'Checking if pincode ${addressModel.zipCode} exists in service locations...');
      final querySnapshot =
          await Globals.firestore.collection('service_locations').get();

      bool isPincodeValid = false;
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        if (data['zipCode'] == addressModel.zipCode) {
          isPincodeValid = true;
          break;
        }
      }

      if (!isPincodeValid) {
        showServiceUnavailableBottomSheet(Get
            .context!); // Show service unavailable message if pincode is not valid
        return;
      }

      // Address update logic if pincode is valid
      final updatedAddress = UserAddressModel(
        id: addressModel.id,
        zipCode: pincodeController.text,
        // country: countryController.text,
        state: stateController.text,
        // district: districtController.text,
        city: cityController.text,
        street: streetController.text,
        platNo: platController.text,
        landmark: landmarkController.text,
        contactNo: contactNo.text,
        location: addressModel.location,
      );

      await productRepository.updateAddress(updatedAddress, userId);

      // Clear data and update addresses
      clearSelectedAddress();
      fetchUserAddresses(userId);
      Navigator.pop(Get.context!);
      CustomToast.showSuccess('Address Updated Successfully');
    } catch (e) {
      // Error snackbar
      CustomToast.showError(
          'Sorry, Failed to update address. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  clearData() {
    cityController.clear();
    pincodeController.clear();
    // districtController.clear();
    stateController.clear();
    // countryController.clear();
    streetController.clear();
    landmarkController.clear();
    platController.clear();
    contactNo.clear();
  }
  // Future<void> updateAddresses(
  //     UserAddressModel addressModel, String userId) async {
  //   // Validate fields and show snackbar if validation fails
  //   validateCountry(countryController.text);
  //   validateState(stateController.text);
  //   // validateDistrict(districtController.text);
  //   validateCity(cityController.text);
  //   validatePincode(pincodeController.text);
  //   validateStreet(streetController.text);
  //   validatePlatNo(platController.text);
  //   validateLandmark(landmarkController.text);
  //   validateContactNo(contactNo.text);
  //
  //   if (!isCountryValid.value ||
  //       !isStateValid.value ||
  //       // !isDistrictValid.value ||
  //       !isCityValid.value ||
  //       !isPincodeValid.value ||
  //       !isStreetValid.value ||
  //       // !isplatValid.value ||
  //       // !islandmarkValid.value ||
  //       !isContactValid.value) {
  //     // Get.snackbar(
  //
  //     Get.snackbar(
  //       "Success",
  //       "Address Deleted successfully",
  //       snackPosition: SnackPosition.TOP,
  //       backgroundColor: Colors.green,
  //       colorText: Colors.white,
  //       duration: Duration(seconds: 3),
  //     );
  //     return; // Early exit if validation fails
  //   }
  //
  //   try {
  //     // Address update logic
  //     final updatedAddress = UserAddressModel(
  //       id: addressModel.id,
  //       zipCode: pincodeController.text,
  //       country: countryController.text,
  //       state: stateController.text,
  //       // district: districtController.text,
  //       city: cityController.text,
  //       street: streetController.text,
  //       platNo: platController.text,
  //       // landmark: landmarkController.text,
  //       contactNo: contactNo.text,
  //       location: addressModel.location,
  //     );
  //
  //     await productRepository.updateAddress(updatedAddress, userId);
  //
  //     // Clear data and update addresses
  //     clearSelectedAddress();
  //     fetchUserAddresses(userId);
  //     Navigator.pop(Get.context!);
  //     CustomToast.showSuccess('Address Updated Successfully');
  //     // Success snackbar
  //   } catch (e) {
  //     // Error snackbar
  //     CustomToast.showError(
  //         'Sorry, Failed to update address. Please try again.');
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  //
  // clearData() {
  //   cityController.clear();
  //   pincodeController.clear();
  //   // districtController.clear();
  //   stateController.clear();
  //   countryController.clear();
  //   streetController.clear();
  //   landmarkController.clear();
  //   platController.clear();
  //   contactNo.clear();
  // }

  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    if (Globals.userId != null) {
      fetchUserAddresses(Globals.userId!);
    }
    // updateAddress();
  }
}
