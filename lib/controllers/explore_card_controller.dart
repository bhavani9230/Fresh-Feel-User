import 'package:get/get.dart';
import 'package:vavfoods/globals/cart_globals.dart';
import 'package:vavfoods/globals/globals.dart';

import '../data/models/cart_data_model.dart';
import '../data/models/cart_model.dart';
import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';
import '../presentation/screens/maintab_screen.dart';
import '../presentation/widgets/custom_snackbar.dart';

class ExploreCardController extends GetxController {
  final ProductRepository productRepository;
  ExploreCardController({required this.productRepository});

  var isLoading = false.obs;

  RxDouble totalTip = 0.0.obs;
  RxDouble expressDelivery = 0.0.obs;
  var selectedTip = 0.0.obs;
  var isOtherSelected = true.obs;
  var isExpressDelivery = false.obs;

  var productItemsVeggies = <ProductModel>[].obs;
  var productItemsFruits = <ProductModel>[].obs;
  var categoryIdFruits = "".obs;
  var categoryIdVeggies = ''.obs;
  RxSet<String> loadingProductIds = <String>{}.obs;

  @override
  onInit() async {
    super.onInit();
    await fetchCartItems();
    fetchFruitsVeggies();
  }

  fetchFruitsVeggies() async {
    await fetchCategoryIdByName("Fruits");
    await fetchCategoryIdByName("Vegetables");
    fetchProductsByCategoryId(categoryIdFruits.value);
    fetchProductsByCategoryId(categoryIdVeggies.value);
  }

  void initializeProduct(String productId) {
    if (!CartGlobals.productCartData.containsKey(productId)) {
      CartGlobals.productCartData[productId] = CartData();
    }
  }

  double get totalAmount {
    double cartTotal = 0;

    // Iterate over the productCartData map values
    for (var cartData in CartGlobals.productCartData.values) {
      cartTotal +=
          cartData.cartItemQuantity.value * cartData.cartItemPrice.value;
    }

    // Include additional charges if needed
    return cartTotal + totalTip.value + expressDelivery.value;
  }

  Future<void> fetchCartItems() async {
    try {
      final fetchedCartItems = await productRepository.fetchCartItems();
      CartGlobals.cartItems.clear();
      CartGlobals.productCartData.clear();
      CartGlobals.cartItems.assignAll(fetchedCartItems);

      for (var item in fetchedCartItems) {
        CartGlobals.productCartData[item.productId] = CartData(
          cartId: item.cartId,
          cartItemQuantity: item.quantity.value,
          cartItemPrice: item.price,
          cartImageUrl: item.productImg,
        );
      }
    } catch (e) {
      CustomToast.showError('Error fetching cart items: $e');
    }
  }

  void setLoading(String productId, bool isLoading) {
    if (isLoading) {
      loadingProductIds.add(productId);
    } else {
      loadingProductIds.remove(productId);
    }
  }

  Future<void> fetchCategoryIdByName(String categoryName) async {
    try {
      String? id = await productRepository.getCategoryIdByName(categoryName);
      if (id != null) {
        if (categoryName == 'Fruits') {
          categoryIdFruits.value = id;
        } else if (categoryName == 'Vegetables') {
          categoryIdVeggies.value = id;
        }
      } else {
        print("Category not found");
      }
    } catch (e) {
      print("Error in fetchCategoryIdByName: $e");
    }
  }

  Future<void> fetchProductsByCategoryId(String categoryId) async {
    try {
      // Fetch all products from the repository
      List<ProductModel> products =
          await productRepository.fetchProductsByCategory(categoryId);

      // Filter products
      List<ProductModel> filteredProducts = products.where((product) {
        bool isInCart = CartGlobals.cartItems
            .any((cartItem) => cartItem.productId == product.productId);
        bool isOutOfStock = product.stockQuantity < 1;
        return !isInCart && !isOutOfStock;
      }).toList();

      // Assign filtered products based on category ID
      if (categoryId == categoryIdFruits.value) {
        productItemsFruits.assignAll(filteredProducts);
      } else if (categoryId == categoryIdVeggies.value) {
        productItemsVeggies.assignAll(filteredProducts);
      }
    } catch (e) {
      print("Error in fetchProductsByCategoryId: $e");
    }
  }

  Future<void> getCartIdByProductId(String productId) async {
    try {
      final cartItem = CartGlobals.cartItems
          .firstWhere((item) => item.productId == productId);
      if (CartGlobals.productCartData[productId] != null) {
        CartGlobals.productCartData[productId]!.cartId.value = cartItem.cartId;
        CartGlobals.productCartData[productId]!.cartItemQuantity.value =
            cartItem.quantity.value;
        CartGlobals.productCartData[productId]!.cartItemPrice.value =
            cartItem.price;
        CartGlobals.productCartData[productId]!.cartImageUrl.value =
            cartItem.productImg;
      }
    } catch (e) {
      CustomToast.showError('Error retrieving cart item for product: $e');
      CartGlobals.productCartData[productId]?.cartId.value =
          ''; // Reset if not found
    }
  }

  Future<bool> addItemToCart(CartModel cartModel) async {
    isLoading(true);

    // Ensure `cartData` exists for the product
    var cartData = CartGlobals.productCartData[cartModel.productId];
    if (cartData == null) {
      cartData = CartData(); // Initialize a new CartData object
      CartGlobals.productCartData[cartModel.productId] = cartData;
    }

    try {
      cartData.isLoading.value = true; // Start loading

      // Check if the item already exists
      bool itemExists = CartGlobals.cartItems
          .any((item) => item.productId == cartModel.productId);
      // if (itemExists) {
      //   CustomToast.showError('Item already exists in the cart.');
      //   cartData.isLoading.value = false;
      //   return true; // Item is already in cart
      // }

      // Optimistically add to the local list
      CartGlobals.cartItems.add(cartModel);

      // Add item to backend
      String result = await productRepository.addItemToCart(cartModel);

      if (result == 'Success') {
        // Fetch updated cart items and cartId for the product
        await fetchCartItems();
        await getCartIdByProductId(cartModel.productId);
        update(); // Update the UI
        CustomToast.showSuccess('Item added to cart successfully');
        cartData.isLoading.value = false;
        return true; // Successfully added
      } else {
        // Revert optimistic update on failure
        CartGlobals.cartItems
            .removeWhere((item) => item.productId == cartModel.productId);
        CustomToast.showError('Failed to add item to cart: $result');
        cartData.isLoading.value = false;
        return false;
      }
    } catch (e) {
      // Handle error case
      CustomToast.showError('Error adding item to cart: $e');
      CartGlobals.cartItems.removeWhere(
          (item) => item.productId == cartModel.productId); // Cleanup
      cartData.isLoading.value = false;
      return false;
    } finally {
      isLoading(false);
    }
  }

  Future<void> goToCart(String productId) async {
    final cartData = CartGlobals.productCartData[productId];
    if (cartData != null) {
      await productRepository.updateCartItem(
          cartData.cartId.value, cartData.cartItemQuantity.value);
      await fetchCartItems();
      cartData.isCartUpdated.value = true;
    }
    Get.off(() => MainTabScreen(initialTab: 2));
  }

  Future<void> updateItemToCart(String cartId) async {
    final productEntry = CartGlobals.productCartData.entries.firstWhere(
      (entry) => entry.value.cartId.value == cartId,
      orElse: () =>
          MapEntry('', CartData()), // Return an empty MapEntry if not found
    );

    if (productEntry.key == '') {
      // Handle the case where the cart item is not found
      CustomToast.showError('Cart with ID $cartId not found.');
      return; // Exit the function early if not found
    }

    final productId =
        productEntry.key; // Extract productId from the found entry
    final cartData = productEntry.value;

    await productRepository.updateCartItem(cartData.cartId.value,
        CartGlobals.productCartData[productId]!.cartItemQuantity.value);
    await fetchCartItems();
  }

  Future<void> removeItemFromCart(String cartId) async {
    try {
      // Find the product with the given cartId
      final productEntry = CartGlobals.productCartData.entries.firstWhere(
        (entry) => entry.value.cartId.value == cartId,
        orElse: () =>
            MapEntry('', CartData()), // Return an empty MapEntry if not found
      );

      if (productEntry.key == '') {
        // Handle the case where the cart item is not found
        CustomToast.showError('Cart with ID $cartId not found.');
        return; // Exit the function early if not found
      }

      final productId =
          productEntry.key; // Extract productId from the found entry
      final cartData = productEntry.value;
      cartData.isLoading.value = true;

      // Remove the item from the cart
      String result = await productRepository.removeItemFromCart(cartId);
      cartData.isCartUpdated.value = true;

      if (result == 'Success') {
        // Remove the product entry from productCartData
        cartData.isLoading.value = false;
        CartGlobals.productCartData.remove(productId);
        await fetchCartItems();
        CustomToast.showSuccess('Item removed from cart successfully');
      } else {
        CustomToast.showError('Failed to remove item from cart: $result');
      }
    } catch (e) {
      CustomToast.showError('Error removing item from cart: $e');
    }
  }

  Future<void> incrementQuantity(String cartId) async {
    try {
      final productEntry = CartGlobals.productCartData.entries.firstWhere(
        (entry) => entry.value.cartId.value == cartId,
      );
      final cartData = productEntry.value;
      cartData.cartItemQuantity.value++;
      cartData.isCartUpdated.value = true;
      cartData.isCartProductChanged.value = true;
    } catch (e) {
      print('Cart with ID $cartId not found.');
    }
  }

  Future<void> decrementQuantity(String cartId) async {
    try {
      // Find the product with the given cartId
      final productEntry = CartGlobals.productCartData.entries.firstWhere(
        (entry) => entry.value.cartId.value == cartId,
      );

      final cartData = productEntry.value;

      if (cartData.cartItemQuantity.value > 1) {
        cartData.cartItemQuantity.value--;
        cartData.isCartUpdated.value = true;
        cartData.isCartProductChanged.value = true;
      } else {
        cartData.isLoading.value = true;
        CartGlobals.cartItems.removeWhere((item) => item.productId == cartId);
        for (var entry in CartGlobals.productCartData.entries) {
          final cartData = entry.value;
          if (cartData.isCartProductChanged.value) {
            updateItemToCart(cartData.cartId.value);
          }
        }
        await removeItemFromCart(cartId);
        cartData.isLoading.value = false;
        cartData.isCartUpdated.value = true;
        cartData.isCartProductChanged.value = true;
        cartData.cartId.value = '';
      }
    } catch (e) {
      print('Cart with ID $cartId not found.');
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
  }

  void resetDeliveryAndTip() {
    expressDelivery.value = 0.0; // Set to normal delivery
    selectedTip.value = 0.0; // Reset tip to 0
  }
}
