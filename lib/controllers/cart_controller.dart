import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vavfoods/data/models/cart_model.dart';
import 'package:vavfoods/data/models/product_model.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';
import 'package:vavfoods/presentation/screens/maintab_screen.dart';
import 'package:vavfoods/presentation/widgets/custom_snackbar.dart';

import '../data/models/cart_data_model.dart';
import '../globals/cart_globals.dart';
import '../routes/routes.dart';

class CartController extends GetxController {
  final ProductRepository productRepository;
  CartController({
    required this.productRepository,
  });
  //var cartItems = <CartModel>[].obs;
  // Badge count to show the number of unique items in the cart
  RxInt badgeCount = 0.obs;

  var productDetails = <String, ProductModel>{}.obs;
  var isLoading = false.obs;
  var isLoadingquant = true.obs;

  // var selectedInstructions =
  //     ''.obs; // Observable to store delivery instructions
  var isCallWhenArrive = false.obs;
  var isLeaveAtDoor = false.obs;
  var isDontRingBell = false.obs;
  var customInstruction = ''.obs;

  var productItems = <ProductModel>[].obs;
  var categoryId = "".obs;

  RxDouble totalTip = 0.0.obs;
  // RxDouble totalAmount = 0.0.obs;
  RxDouble expressDelivery = 0.0.obs;

  var cartAmount = 0.0.obs;
  var selectedTip = 0.0.obs;
  var isOtherSelected = true.obs;
  var taxAmount = 0.0.obs;
  var deliveryHandling = 0.0.obs;
  var isExpressDelivery = false.obs;
  var selectedAddress = ''.obs;
  var addressId = "".obs;

  var cartId = ''.obs;
  var cartItemQuantity = 1.obs;
  var cartItemPrice = 0.0.obs;
  var cartImageUrl = ''.obs;
  var isCartUpdated = false.obs;
  final RxList<CartModel> cartItems = RxList<CartModel>();

  @override
  onInit() async {
    super.onInit();
    await fetchCategoryIdByName("Fruits");
    fetchCartItems();
    updateBadgeCount(); // Initialize badge count
    fetchProductsByCategoryId(categoryId.value);
  }

  clearData() {
    cartId = ''.obs;
    cartItemQuantity = 1.obs;
    cartItemPrice = 0.0.obs;
    cartImageUrl = ''.obs;
    isCartUpdated = false.obs;
  }

  Future<void> fetchCartItems() async {
    try {
      final fetchedCartItems = await productRepository.fetchCartItems();
      cartItems.assignAll(fetchedCartItems);
      updateBadgeCount(); // Update badge count whenever cart items are fetched
      // selectedItems.clear();
      // selectedItems.assignAll(fetchedCartItems);
    } catch (e) {
      CustomToast.showError('Error fetching cart items $e');
    }
  }

  Future<void> getCartIdByProductId(String productId) async {
    try {
      final cartItem =
          cartItems.firstWhere((item) => item.productId == productId);
      cartId.value = cartItem.cartId;
      cartItemQuantity.value = cartItem.quantity.value;
      cartItemPrice.value = cartItem.price;
      cartImageUrl.value = cartItem.productImg;
    } catch (e) {
      cartId.value = '';
    }
  }

  Future<bool> addItemToCart(CartModel cartModel) async {
    isLoading(true);
    try {
      badgeCount.value++; // Increment the badge count
      update(); // Notify listeners
      // bool itemExists =
      //     cartItems.any((item) => item.productId == cartModel.productId);
      // if (itemExists) {
      //   CustomToast.showError('Item already exists in the cart.');
      //   return true; // Exit the method if the item already exists
      // }
      var cartData = CartGlobals.productCartData[cartModel.productId];
      if (cartData == null) {
        cartData = CartData(); // Initialize a new CartData object
        CartGlobals.productCartData[cartModel.productId] = cartData;
      }
      CartGlobals.cartItems.add(cartModel);

      //cartItems.add(cartModel);

      // Optimistically add to local list to prevent duplicate adds on rapid tap
      String result = await productRepository.addItemToCart(cartModel);

      //   if (result == 'Success') {
      //     await fetchCartItems();
      //     await getCartIdByProductId(cartModel.productId);
      //     CustomToast.showSuccess('Item added to cart successfully');
      //     return false;
      //   } else {
      //     CustomToast.showError('Failed to add item to cart: $result');
      //     cartItems.removeWhere((item) => item.productId == cartModel.productId);
      //     return false;
      //   }
      // } catch (e) {
      //   CustomToast.showError('Error adding item to cart: $e');
      //   return false;
      // } finally {
      //   isLoading(false);
      // }
      if (result == 'Success') {
        await fetchCartItems(); // Refresh the cart
        update(); // Trigger UI update
        CustomToast.showSuccess('Item added to cart successfully');
        return true;
      } else {
        CartGlobals.cartItems
            .removeWhere((item) => item.productId == cartModel.productId);
        CustomToast.showError('Failed to add item to cart: $result');
        return false;
      }
    } catch (e) {
      CustomToast.showError('Error adding item to cart: $e');
      return false;
    } finally {
      isLoading(false);
    }
  }

  goToCart() async {
    if (!isCartUpdated.value) {
      await productRepository.updateCartItem(
          cartId.value, cartItemQuantity.value);
      await clearData();
      await fetchCartItems();
      isCartUpdated.value = true;
    }
    Get.off(() => MainTabScreen(
          initialTab: 2,
        ));
  }

  Future<void> updateItemToCart() async {
    await productRepository.updateCartItem(
        cartId.value, cartItemQuantity.value);
    await clearData();
    await fetchCartItems();
  }

  Future<void> removeItemFromCart(String cartId) async {
    try {
      isLoading(true);

      String result = await productRepository.removeItemFromCart(cartId);

      if (badgeCount.value > 0) {
        badgeCount.value--; // Decrement the badge count
        update(); // Notify listeners
      }

      if (result == 'Success') {
        await fetchCartItems();
        CustomToast.showSuccess('Item removed from cart successfully');
      } else {
        CustomToast.showError('Failed to remove item from cart: $result');
        // print(result);
      }
    } catch (e) {
      CustomToast.showError('Error removing item from cart: $e');
    } finally {
      isLoading(false);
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
      // print("error fetching product details:$e");
    }
  }

  double get totalAmount {
    // Consolidate total calculation here, including selected items, tips, and delivery fee.
    double cartTotal = 0;
    for (var item in cartItems) {
      cartTotal += item.quantity * item.price;
      cartAmount.value = cartTotal;
    }
    return cartTotal + totalTip.value + expressDelivery.value;
  }

  Future<void> incrementQuantity(String cartId) async {
    try {
      cartItemQuantity.value++;
      update();
    } catch (e) {
      // print("Error incrementing quantity: $e");
    }
  }

  Future<void> decrementQuantity(String productCartId) async {
    try {
      if (cartItemQuantity.value > 1) {
        cartItemQuantity.value--;
        update();
      } else {
        cartItems.remove(cartItemQuantity.value);
        await productRepository.removeItemFromCart(productCartId);
        cartId.value = '';
        fetchCartItems();
      }
    } catch (e) {
      // print("Error decrementing quantity: $e");
    }
  }

  void updateBadgeCount() {
    badgeCount.value =
        cartItems.length; // Update badge count based on cart items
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
        // print("Category not found");
      }
    } catch (e) {
      // print("Error in fetchCategoryIdByName: $e");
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
      // print("Error in fetchProductsByCategoryId: $e");
    }
  }

  void toggleTipSelection(double tip) {
    if (selectedTip.value == tip) {
      selectedTip.value = 0; // Deselect if the same tip is selected again.
      totalTip.value = 0;
    } else {
      selectedTip.value = tip; // Set selected tip.
      isOtherSelected.value = false;
      totalTip.value = tip;
    }
    update();
  }

  void selectOtherTip() {
    isOtherSelected.value = true; // Set "Other" as selected
    selectedTip.value = 0; // Ensure no other tip is selected
    totalTip.value = 0;
  }

  void deselectOtherTip() {
    isOtherSelected.value = false; // Deselect "Other"
  }

  void setCustomTip(double customTip) {
    totalTip.value = customTip; // Update total tip with custom input
    update(); // Update the total amount
  }

  void updateProductDeliveryFee(String deliveryType) {
    expressDelivery.value = (deliveryType == "Express") ? 30.0 : 0.0;
    isExpressDelivery.value = true;
    update();
  }

  void resetDeliveryAndTip() {
    expressDelivery.value = 0.0; // Set to normal delivery
    selectedTip.value = 0.0; // Reset tip to 0
    update();
  }

  // void updateInstructions() {
  //   String instructions = '';
  //   if (isCallWhenArrive.value) customInstruction.value += 'Call when you arrive, ';
  //   if (isLeaveAtDoor.value) customInstruction.value += 'Leave at the door, ';
  //   if (isDontRingBell.value)customInstruction.value += "Don't ring the bell, ";
  //   if (customInstruction.isNotEmpty) instructions += customInstruction.value;

  //   // Remove trailing comma and space
  //   // selectedInstructions.value =
  //   //     instructions.trimRight().replaceAll(RegExp(r',\s*$'), '');
  //   // print(selectedInstructions.value);
  // }

  // void toggleCallWhenArrive() {
  //   isCallWhenArrive.value = !isCallWhenArrive.value;
  //   updateInstructions();
  // }

  // void toggleLeaveAtDoor() {
  //   isLeaveAtDoor.value = !isLeaveAtDoor.value;
  //   updateInstructions();
  // }

  // void toggleDontRingBell() {
  //   isDontRingBell.value = !isDontRingBell.value;
  //   updateInstructions();
  // }

  // void setCustomInstruction(String instruction) {
  //   customInstruction.value = instruction;
  //   updateInstructions();
  // }

  void updateSelectedAddress(String address) {
    selectedAddress.value = address;
  }

  void updateQuantity(String productId, int newQuantity) {
    final index = cartItems.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      cartItems[index].quantity.value = newQuantity;
    }
  }

  @override
  void onClose() {
    super.onClose();
    cartItems.close();
    badgeCount.close();
  }
}
