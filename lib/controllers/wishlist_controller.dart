import 'package:get/get.dart';
import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';
import '../presentation/widgets/custom_snackbar.dart';

class WishlistController extends GetxController {
  final ProductRepository productRepository;

  WishlistController({required this.productRepository});

  RxList<ProductModel> wishlist = <ProductModel>[].obs;
  var isLoading = false.obs;

  var totalAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    // fetchWishlist();
  }

  // Update the total amount whenever the wishlist is modified
  void updateTotalAmount() {
    totalAmount.value = wishlist.fold(0.0,
        (sum, product) => sum + product.productPrice * 1);
  }

  // Fetch wishlist items with product details

  void fetchWishlist() {
    isLoading(true);
    productRepository.fetchWishlistItems().listen((fetchedWishlistItems) {
      wishlist.assignAll(fetchedWishlistItems); // Replace current items
      updateTotalAmount(); // Calculate total after fetching items
      isLoading(false);
    }, onError: (e) {
      CustomToast.showError('Error fetching wishlist: $e');
      isLoading(false);
    });
  }

  // Check if a product is in the wishlist
  bool isInWishlist(String productId) {
    return wishlist.any((product) => product.productId == productId);
  }

  Future<void> toggleWishlistItem(String productId) async {
    try {
      isLoading(true);
      if (isInWishlist(productId)) {
        await productRepository.removeItemFromWishlist(productId);
        wishlist.removeWhere((product) => product.productId == productId);
        updateTotalAmount();
        CustomToast.showSuccess('Item removed from Wishlist');
      } else {
        await productRepository.addItemToWishlist(productId);
        final productData =
            await productRepository.getWishlistDetailsByProductById(productId);
        // CustomToast.showSuccess('Item added to Wishlist');
        if (productData != null && !isInWishlist(productId)) {
          // Avoid duplicate
          wishlist.add(productData);
          updateTotalAmount();
          CustomToast.showSuccess('Item added to Wishlist');
        }
      }
    } catch (e) {
      CustomToast.showError('Error toggling wishlist item: $e');
    } finally {
      isLoading(false);
    }
  }

  // Add an item to the wishlist
  Future<void> addItemToWishlist(String productId) async {
    try {
      isLoading(true);
      final result = await productRepository.addItemToWishlist(productId);

      if (result == 'Success') {
        final productData =
            await productRepository.getWishlistDetailsByProductById(productId);
        if (productData != null) {
          wishlist.add(productData);
          CustomToast.showSuccess('Item added to Wishlist successfully');
        }
      } else {
        CustomToast.showError('Failed to add item to Wishlist: $result');
        // print("Failed to add item to Wishlist: $result");
      }
    } catch (e) {
      CustomToast.showError('Failed to add item to Wishlist: $e');
      // print("Failed to add item to Wishlist: $e");
    } finally {
      isLoading(false);
    }
  }

  // Remove an item from the wishlist
  Future<void> removeItemFromWishlist(String productId) async {
    try {
      isLoading(true);
      final result = await productRepository.removeItemFromWishlist(productId);

      if (result == 'Success') {
        wishlist.removeWhere((product) => product.productId == productId);
        CustomToast.showSuccess('Item removed from Wishlist successfully');
      } else {
        CustomToast.showError('Failed to remove item from Wishlist: $result');
      }
    } catch (e) {
      CustomToast.showError('Error removing item from Wishlist: $e');
    } finally {
      isLoading(false);
    }
  }
}
