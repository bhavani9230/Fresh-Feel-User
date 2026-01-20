import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/product_model.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';

import '../data/models/cart_data_model.dart';
import '../globals/cart_globals.dart';

class CartControllerForCartScreen extends GetxController {
  final ProductRepository productRepository;
  CartControllerForCartScreen({
    required this.productRepository,
  });
  var cartItems = <CartModel>[].obs;

  var productDetails = <String, ProductModel>{}.obs;
  var isLoading = false.obs;
  var isLoadingquant = true.obs;

  var selectedInstructions =
      ''.obs; // Observable to store delivery instructions
  var isCallWhenArrive = false.obs;
  var isLeaveAtDoor = false.obs;
  var isDontRingBell = false.obs;
  var customInstruction = ''.obs;
  RxInt badgeCount = 0.obs;

  var productItems = <ProductModel>[].obs;
  var categoryId = "".obs;

  var cartAmount = 0.0.obs;

  var taxAmount = 0.0.obs;
  var deliveryHandling = 0.0.obs;
  var selectedAddress = ''.obs;
  var addressId = "".obs;
  var cartId = ''.obs;
  var cartItemQuantity = 1.obs;
  var cartItemPrice = 0.0.obs;
  var cartImageUrl = ''.obs;
  var isCartUpdated = false.obs;

  var selectedAddresszipCode = ''.obs; // Add this line in your controller
  RxBool isCustomInstructionValid = true.obs;

  final customInstructionController = TextEditingController();

  @override
  onInit() async {
    super.onInit();
    await fetchCategoryIdByName("Fruits");
    fetchCartItems();
    fetchProductsByCategoryId(categoryId.value);
    loadSelectedAddress();
  }

//   void clearSelectedAddress{
//     selectedAddress.value='';
//     selectedAddresszipCode.value='';
//     addressId.value='';
//
// }
  void clearCustomInstruction() {
    customInstruction.value = ''; // Reset the observable value
    customInstructionController.clear(); // Clear the text field
  }

  Future<void> loadSelectedAddress() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedAddress = prefs.getString('selectedAddress');
    if (savedAddress != null) {
      selectedAddress.value = savedAddress;
    }
  }

  void updateSelectedAddress(String address) async {
    selectedAddress.value = address;

    // Store the selected address in SharedPreferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedAddress', address);

    update(); // Notify listeners of the change
  }

  Future<void> fetchCartItems() async {
    try {
      final fetchedCartItems = await productRepository.fetchCartItems();
      cartItems.assignAll(fetchedCartItems);
      // selectedItems.clear();
      // selectedItems.assignAll(fetchedCartItems);
    } catch (e) {
      CustomToast.showError('Error fetching cart items $e');
    }
  }

  // Future<void> addItemToCart(CartModel cartModel) async {
  //   try {
  //     isLoading(true);
  //     bool itemExists =
  //         cartItems.any((item) => item.productId == cartModel.productId);
  //     if (itemExists) {
  //       CustomToast.showError('Item already exists in the cart.');
  //       return; // Exit the method if the item already exists
  //     }
  //
  //     String result = await productRepository.addItemToCart(cartModel);
  //
  //     if (result == 'Success') {
  //       await fetchCartItems();
  //       CustomToast.showSuccess('Item added to cart successfully');
  //     } else {
  //       CustomToast.showError('Failed to add item to cart: $result');
  //       print(result);
  //     }
  //   } catch (e) {
  //     CustomToast.showError('Error adding item to cart: $e');
  //   } finally {
  //     isLoading(false);
  //   }
  // }

  // Future<bool> addItemToCart(CartModel cartModel) async {
  //   isLoading(true);
  //   try {
  //     badgeCount.value++; // Increment the badge count
  //     update(); // Notify listeners
  //     // bool itemExists =
  //     //     cartItems.any((item) => item.productId == cartModel.productId);
  //     // if (itemExists) {
  //     //   CustomToast.showError('Item already exists in the cart.');
  //     //   return true; // Exit the method if the item already exists
  //     // }
  //     var cartData = CartGlobals.productCartData[cartModel.productId];
  //     if (cartData == null) {
  //       cartData = CartData(); // Initialize a new CartData object
  //       CartGlobals.productCartData[cartModel.productId] = cartData;
  //     }
  //     CartGlobals.cartItems.add(cartModel);
  //
  //     //cartItems.add(cartModel);
  //
  //     // Optimistically add to local list to prevent duplicate adds on rapid tap
  //     String result = await productRepository.addItemToCart(cartModel);
  //
  //     //   if (result == 'Success') {
  //     //     await fetchCartItems();
  //     //     await getCartIdByProductId(cartModel.productId);
  //     //     CustomToast.showSuccess('Item added to cart successfully');
  //     //     return false;
  //     //   } else {
  //     //     CustomToast.showError('Failed to add item to cart: $result');
  //     //     cartItems.removeWhere((item) => item.productId == cartModel.productId);
  //     //     return false;
  //     //   }
  //     // } catch (e) {
  //     //   CustomToast.showError('Error adding item to cart: $e');
  //     //   return false;
  //     // } finally {
  //     //   isLoading(false);
  //     // }
  //     if (result == 'Success') {
  //       await fetchCartItems(); // Refresh the cart
  //       update(); // Trigger UI update
  //       CustomToast.showSuccess('Item added to cart successfully');
  //       return true;
  //     } else {
  //       CartGlobals.cartItems
  //           .removeWhere((item) => item.productId == cartModel.productId);
  //       badgeCount.value--;
  //       CustomToast.showError('Failed to add item to cart: $result');
  //
  //       return false;
  //     }
  //   } catch (e) {
  //     CustomToast.showError('Error adding item to cart: $e');
  //     return false;
  //   } finally {
  //     isLoading(false);
  //   }
  // }
  //
  // Future<void> removeItemFromCart(String cartId) async {
  //   try {
  //     isLoading(true);
  //
  //     String result = await productRepository.removeItemFromCart(cartId);
  //
  //     if (result == 'Success') {
  //       await fetchCartItems();
  //       CustomToast.showSuccess('Item removed from cart successfully');
  //     } else {
  //       CustomToast.showError('Failed to remove item from cart: $result');
  //       print(result);
  //     }
  //   } catch (e) {
  //     CustomToast.showError('Error removing item from cart: $e');
  //   } finally {
  //     isLoading(false);
  //   }
  // }
  Future<bool> addItemToCart(CartModel cartModel) async {
    isLoading(true); // Show loading indicator
    try {
      // Check if the product already exists in the cart
      var cartData = CartGlobals.productCartData[cartModel.productId];
      if (cartData == null) {
        // Initialize a new CartData object for the product
        cartData = CartData(cartItemQuantity: 1);
        CartGlobals.productCartData[cartModel.productId] = cartData;

        // Add the product to the cart
        CartGlobals.cartItems.add(cartModel);
      } else {
        // Product already exists in cart, update the quantity locally
        cartData.cartItemQuantity.value += 1;
      }

      // Optimistically increment the badge count
      badgeCount.value++;
      update(); // Notify UI listeners

      // Add the item to the backend cart
      String result = await productRepository.addItemToCart(cartModel);

      if (result == 'Success') {
        await fetchCartItems(); // Refresh cart from backend
        update(); // Trigger UI update
        CustomToast.showSuccess('Item added to cart successfully');
        return true;
      } else {
        // Revert changes on failure
        if (cartData.cartItemQuantity.value == 1) {
          CartGlobals.cartItems
              .removeWhere((item) => item.productId == cartModel.productId);
          CartGlobals.productCartData.remove(cartModel.productId);
        } else {
          cartData.cartItemQuantity.value -= 1;
        }
        badgeCount.value--;
        update();
        CustomToast.showError('Failed to add item to cart: $result');
        return false;
      }
    } catch (e) {
      // Handle unexpected errors
      CustomToast.showError('Error adding item to cart: $e');
      return false;
    } finally {
      isLoading(false); // Stop loading indicator
    }
  }

  Future<void> fetchSingleProductByCategory(String productId) async {
    try {
      if (!productDetails.containsKey(productId)) {
        // Only fetch if not already fetched
        ProductModel? product =
            await productRepository.fetchSingleProductByCategory(productId);
        if (product != null) {
          productDetails[productId] = product;
        }
      }
    } catch (e) {
      print("error fetching product details:$e");
    }
  }

  Future<void> incrementQuantity(String cartId) async {
    try {
      isLoadingquant.value = true;
      final item = cartItems.firstWhere((item) => item.cartId == cartId);
      item.quantity.value++; // Increment the quantity in the model directly
      update(); // Notify listeners of the change
    } catch (e) {
      print("Error incrementing quantity: $e");
    } finally {
      isLoadingquant.value = false;
    }
  }

  Future<void> decrementQuantity(String cartId) async {
    try {
      isLoadingquant.value = true;
      final item = cartItems.firstWhere((item) => item.cartId == cartId);
      if (item.quantity.value > 1) {
        // Prevent quantity from going below 1
        item.quantity.value--; // Decrement the quantity in the model directly
        update(); // Notify listeners of the change
      } else {
        cartItems.remove(item);
        await productRepository.removeItemFromCart(item.cartId);
      }
    } catch (e) {
      print("Error decrementing quantity: $e");
    } finally {
      isLoadingquant.value = false;
    }
  }

//  void toggleItemSelection(int index) {
//   final item = cartItems[index];
//   item.isSelected.value = !item.isSelected.value;
//   update(); // Notify listeners of the change
// }
  Future<void> fetchCategoryIdByName(String categoryName) async {
    try {
      String? id = await productRepository.getCategoryIdByName(categoryName);
      if (id != null) {
        categoryId.value =
            id; // Store the fetched categoryId in an observable variable
      } else {
        print("Category not found");
      }
    } catch (e) {
      print("Error in fetchCategoryIdByName: $e");
    }
  }

  //fetchproducts by categoryId
  Future<void> fetchProductsByCategoryId(String categoryId) async {
    try {
      List<ProductModel> products =
          await productRepository.fetchProductsByCategory(categoryId);
      productItems
          .assignAll(products); // Updates observable list with fetched products
    } catch (e) {
      print("Error in fetchProductsByCategoryId: $e");
    }
  }

//   // Add the method to validate the zip code
  Future<bool> validatezipCode(String zipCode) async {
    try {
      bool isValid = await productRepository.validatezipCode(zipCode);

      if (isValid) {
        // Assign the valid zip code to the observable variable
        print("Zip code is valid and assigned: $zipCode");
        return true;
      } else {
        print("Zip code validation failed");
        return false;
      }
    } catch (e) {
      print('Error validating zip code: $e');
      return false; // Return false if there's an error
    }

    // try {
    //   // Fetch all documents in the 'service_locations' collection
    //   final querySnapshot = await FirebaseFirestore.instance
    //       .collection('service_locations')
    //       .get();

    //   // Loop through documents to check for matching zipCode
    //   for (var doc in querySnapshot.docs) {
    //     final data = doc.data();
    //     if (data['zipCode'] == zipCode) {

    //       return true; // Zip code is valid
    //     }
    //   }

    //   // If no match found, show an error message
    //   showServiceUnavailableBottomSheet(Get.context!);
    //   return false; // Zip code is not valid
    // } catch (e) {
    //   print('Error validating zip code: $e');
    //   return false; // Return false if there's an error
    // }
  }

  void updateInstructions() {
    String instructions = '';
    if (isCallWhenArrive.value) instructions += 'Call when you arrive, ';
    if (isLeaveAtDoor.value) instructions += 'Leave at the door, ';
    if (isDontRingBell.value) instructions += "Don't ring the bell, ";
    if (customInstruction.isNotEmpty) instructions += customInstruction.value;

    //   if (customInstruction.value.isNotEmpty) {
    //   instructions += '${customInstruction.value}, ';
    // }

    // Remove trailing comma and space
    selectedInstructions.value =
        instructions.trimRight().replaceAll(RegExp(r',\s*$'), '');
  }

  void toggleCallWhenArrive() {
    isCallWhenArrive.value = !isCallWhenArrive.value;
    updateInstructions();
  }

  void toggleLeaveAtDoor() {
    isLeaveAtDoor.value = !isLeaveAtDoor.value;
    updateInstructions();
  }

  void toggleDontRingBell() {
    isDontRingBell.value = !isDontRingBell.value;
    updateInstructions();
  }

  void clearInstructions() {
    isCallWhenArrive.value = false;
    isLeaveAtDoor.value = false;
    isDontRingBell.value = false;
    customInstruction.value = '';
//   setCustomInstruction.value=false;
    selectedInstructions.value = '';
    updateInstructions();
  }

  // void setCustomInstruction(String instruction) {
  //   customInstruction.value = instruction.trim();
  //   updateInstructions();
  // }
  // Cart Controller
  void setCustomInstruction(String instruction) {
    customInstruction.value = instruction.trim(); // Set the value
    validateCustomInstruction(
        instruction.trim()); // Call validateCustomInstruction
    // updateInstructions(); // Optionally update instructions if needed
    if (isCustomInstructionValid.value) {
      updateInstructions(); // Update the selected instructions
    }
    // else{
    //   customInstruction.value=false;
    // }
  }

  Future<void> clearSelectedAddress() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('selectedAddress'); // Clear the stored address
    selectedAddress.value = '';
    selectedAddresszipCode.value = '';
    addressId.value = '';
    update(); // Clear the observable address
  }

  clearData() {
    cartId = ''.obs;
    cartItemQuantity = 1.obs;
    cartItemPrice = 0.0.obs;
    cartImageUrl = ''.obs;
    isCartUpdated = false.obs;
  }

  // Validation method
  void validateCustomInstruction(String value) {
    // If the field is empty, reset the error state
    if (value.isEmpty) {
      isCustomInstructionValid.value = true;
      return;
    }

    final urlPattern = RegExp(
      r'(http|https):\/\/(\w+\.)?[\w\-]+(\.[a-z]+)+([\w\-.,@?^=%&:/+#]*[\w\-@?^=%&/+#])?',
      caseSensitive: false,
    );

    // Check if URL is present in the input
    final isUrlInvalid = urlPattern.hasMatch(value);

    // Check if input contains only letters, numbers, and allowed symbols and length less than 200
    final isValidLength = value.length <= 200;
    final containsInvalidChars = !RegExp(r'^[a-zA-Z0-9,./\-\\ ]*$')
        .hasMatch(value); // Added symbols -, /, ., \

    // Combine conditions: the text should be not empty, no URLs, valid characters, and <= 200 characters
    isCustomInstructionValid.value = value.isNotEmpty &&
        !isUrlInvalid &&
        !containsInvalidChars &&
        isValidLength;
  }
}

void clearSelectedAddress() {}
