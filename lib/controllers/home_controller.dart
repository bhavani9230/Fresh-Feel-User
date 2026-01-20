import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:vavfoods/globals/globals.dart';

import '../data/models/category_model.dart';
import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';

class ProductController extends GetxController {
  final ProductRepository repository;

  ProductController({required this.repository});

  var isLoading = false.obs;

  var categoriesList = <CategoryModel>[].obs;
  var productsList = <ProductModel>[].obs;
  // Add a new observable list for related products
  var relatedProductsList = <ProductModel>[].obs;

//filter
  var filterproductsList = <ProductModel>[].obs;
  var filterCategoriesList = <CategoryModel>[].obs;

  var selectedCategoryProducts = <ProductModel>[].obs;

  Rx<ProductModel?> selectedProducts = Rx<ProductModel?>(null);

  Rx<CategoryModel?> slectedCategory = Rx<CategoryModel?>(null);

  String defaultCategory = "";

  RxString selectedLocation = 'Fetching location...'.obs;
  // bool isServiceAvailable = false;

  var isSetHomeState = false.obs;

  String? productId;

  // A list of locations to choose from
  final List<String> locations = [
    'My Home Bhooja',
    'Office',
    'Friend\'s Place',
    'Grandma\'s House',
    'Sister\'s Apartment',
  ];
//search controller
  var searchText = ''.obs;
  TextEditingController searchController = TextEditingController();
  RxBool isOverlayVisible = false.obs;

  final Globals globals = Get.put(Globals());

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchProducts();
    fetchAddress();
    searchController.addListener(() {
      searchText.value = searchController.text;

      // Ensure that you provide a valid categoryId for updateSearchResults
      if (slectedCategory.value != null) {
        updateSearchResults(
            searchController.text, slectedCategory.value!.categoryId);
      }
    });
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }


  Future<void> fetchAddress() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        selectedLocation.value = "Location services are disabled.";
        return;
      }

      // Check and request permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          selectedLocation.value = "Location permissions are denied.";
          return;
        }
        if (permission == LocationPermission.deniedForever) {
          selectedLocation.value =
              "Location permissions are permanently denied. Enable them in settings.";
          return;
        }
      }

      // Get current location
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Get address details using the location coordinates
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String zipCode = place.postalCode ?? 'No Zip Code Found';
        String address =
            "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}, $zipCode";

        // Check if the zip code exists in service locations
        final querySnapshot =
            await Globals.firestore.collection('service_locations').get();

        bool isPincodeValid =
            querySnapshot.docs.any((doc) => doc['zipCode'] == zipCode);

        if (isPincodeValid) {
          selectedLocation.value = address;
        } else {
          selectedLocation.value =
              "We currently do not provide services at your location. We will update it soon.";
        }
      } else {
        selectedLocation.value = "Address not found.";
      }
    } catch (e) {
      selectedLocation.value = "Failed to fetch address: $e";
    }
  }








  

// // Fetches current location and updates selectedLocation with zip code
//   Future<void> fetchAddress() async {
//     try {
//       // Check if location services are enabled
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         selectedLocation.value = "Location services are disabled.";
//         return;
//       }

//       // Check and request permissions
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         permission = await Geolocator.requestPermission();
//         if (permission == LocationPermission.denied) {
//           selectedLocation.value = "Location permissions are denied.";
//           return;
//         }
//         if (permission == LocationPermission.deniedForever) {
//           selectedLocation.value =
//               "Location permissions are permanently denied. Enable them in settings.";
//           return;
//         }
//       }

//       // Get current location
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       // Get address details
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         position.latitude,
//         position.longitude,
//       );

//       if (placemarks.isNotEmpty) {
//         Placemark place = placemarks.first;
//         String zipCode = place.postalCode ?? 'No Zip Code Found';
//         String address =
//             "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}, $zipCode";

//         // Check if zipCode exists in service locations
//         final querySnapshot =
//             await Globals.firestore.collection('service_locations').get();

//         bool isPincodeValid =
//             querySnapshot.docs.any((doc) => doc['zipCode'] == zipCode);

//         if (isPincodeValid) {
//           selectedLocation.value = address;
//         } else {
//           selectedLocation.value =
//               "We currently do not provide services at your location. We will update it soon.";
//         }
//       } else {
//         selectedLocation.value = "Address not found.";
//       }
//     } catch (e) {
//       selectedLocation.value = "Failed to fetch address: $e";
//     }
//   }

  

  Future<void> fetchCategories() async {
    try {
      final fetchedCategories = await repository.fetchCategories();
      categoriesList.assignAll(fetchedCategories);

      // filterCategoriesList.value = fetchedCategories;
      filterCategoriesList.assignAll(fetchedCategories);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch categories: $e');
    }
  }

  void filterItems(String query) {
    if (query.isEmpty) {
      filterproductsList.value = productsList;
      filterCategoriesList.value = categoriesList;
    } else {
      final lowerCaseQuery = query.toLowerCase();

      // Filter products
      filterproductsList.value = productsList
          .where((product) =>
              product.productName.toLowerCase().contains(lowerCaseQuery))
          .toList();

      // Filter categories
      filterCategoriesList.value = categoriesList
          .where((category) =>
              category.categoryName.toLowerCase().contains(lowerCaseQuery))
          .toList();
    }
  }

  // Update the search results based on the query
  // void updateSearchResults(String query) {
  //   final lowerCaseQuery = query.toLowerCase();

  //   // Filter products and categories based on search text
  //   filterproductsList.value = productsList
  //       .where((product) =>
  //           product.productName.toLowerCase().contains(lowerCaseQuery))
  //       .toList();

  //   filterCategoriesList.value = categoriesList
  //       .where((category) =>
  //           category.categoryName.toLowerCase().contains(lowerCaseQuery))
  //       .toList();
  //   if (query.isEmpty) {
  //     // Reset to show all products in the selected category if query is empty
  //     selectedCategoryProducts.assignAll(productsList
  //         .where((product) =>
  //             product.categoryId == slectedCategory.value?.categoryId)
  //         .toList());
  //   } else {
  //     // Filter selectedCategoryProducts based on search text
  //     selectedCategoryProducts.value = selectedCategoryProducts
  //         .where((product) =>
  //             product.productName.toLowerCase().contains(lowerCaseQuery))
  //         .toList();
  //   }
  // }

  void updateSearchResults(String query, String categoryId) {
    final lowerCaseQuery = query.toLowerCase();

    if (query.isEmpty) {
      // If the search field is cleared, show all products for the selected category
      selectedCategoryProducts.assignAll(productsList
          .where((product) => product.categoryId == categoryId)
          .toList());
    } else {
      // Filter products based on the search query within the selected category
      selectedCategoryProducts.assignAll(productsList
          .where((product) =>
              product.categoryId == categoryId &&
              product.productName.toLowerCase().contains(lowerCaseQuery))
          .toList());
    }
  }

  Future<void> fetchProducts() async {
    try {
      final products = await repository.getAllProducts();
      productsList.assignAll(products);

      // filterproductsList.value = products;
      filterproductsList.assignAll(products);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch products: $e');
    }
  }

  Future<void> fetchProductsByCategory(String categoryId) async {
    try {
      selectedCategoryProducts.clear();
      final products = await repository.fetchProductsByCategory(categoryId);
      selectedCategoryProducts.assignAll(products);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch products: $e');
    }
  }

  Future<void> fetchSingleProductById(String productId) async {
    try {
      isLoading.value = true;

      final ProductModel? product =
          await repository.fetchSingleProductByCategory(productId);

      if (product != null) {
        selectedProducts.value = product;
        try {
          slectedCategory.value = categoriesList.firstWhere(
            (category) => category.categoryId == product.categoryId,
          );
        } catch (e) {
          slectedCategory.value = null;
          // print("No matching category found: $e");
        }
      } else {
        // print("No Products Found");
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch products: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchRelatedProducts(String categoryId) async {
    try {
      final relatedProducts =
          await repository.fetchProductsByCategory(categoryId);
      relatedProductsList.assignAll(relatedProducts); // Use separate list
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch related products: $e');
    }
  }
}












// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:vavfoods/globals/globals.dart';

// import '../data/models/category_model.dart';
// import '../data/models/product_model.dart';
// import '../data/repositories/product_repository.dart';
// import '../presentation/screens/myaddress/permission_bottomsheet.dart';

// class ProductController extends GetxController {
//   final ProductRepository repository;

//   ProductController({required this.repository});

//   var isLoading = false.obs;

//   var categoriesList = <CategoryModel>[].obs;
//   var productsList = <ProductModel>[].obs;
//   // Add a new observable list for related products
//   var relatedProductsList = <ProductModel>[].obs;

// //filter
//   var filterproductsList = <ProductModel>[].obs;
//   var filterCategoriesList = <CategoryModel>[].obs;

//   var selectedCategoryProducts = <ProductModel>[].obs;

//   Rx<ProductModel?> selectedProducts = Rx<ProductModel?>(null);

//   Rx<CategoryModel?> slectedCategory = Rx<CategoryModel?>(null);

//   String defaultCategory = "";

//   RxString selectedLocation = 'Fetching location...'.obs;
//   // bool isServiceAvailable = false;

//   var isSetHomeState = false.obs;

//   String? productId;

//   // A list of locations to choose from
//   final List<String> locations = [
//     'My Home Bhooja',
//     'Office',
//     'Friend\'s Place',
//     'Grandma\'s House',
//     'Sister\'s Apartment',
//   ];
// //search controller
//   var searchText = ''.obs;
//   TextEditingController searchController = TextEditingController();
//   RxBool isOverlayVisible = false.obs;

//   final Globals globals = Get.put(Globals());

//   @override
//   void onInit() {
//     super.onInit();
//     fetchCategories();
//     fetchProducts();
//     fetchAddress();
//     searchController.addListener(() {
//       searchText.value = searchController.text;

//       // Ensure that you provide a valid categoryId for updateSearchResults
//       if (slectedCategory.value != null) {
//         updateSearchResults(
//             searchController.text, slectedCategory.value!.categoryId);
//       }
//     });
//   }

//   @override
//   void onClose() {
//     searchController.dispose();
//     super.onClose();
//   }

//   Future<void> fetchAddress() async {
//     try {
//       // Check if location services are enabled
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         print("Location services are disabled.");
//         return;
//       }

//       // Check and request permissions
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         print("Location Permission Denied.");
//         return;
//       }

//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission == LocationPermission.denied ||
//             permission == LocationPermission.deniedForever) {
//           selectedLocation.value = "Location permissions are denied.";
//           return;
//         }
//       }

//       // Get current location
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       // Get address details
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         position.latitude,
//         position.longitude,
//       );

//       if (placemarks.isNotEmpty) {
//         Placemark place = placemarks.first;
//         String zipCode = place.postalCode ?? 'No Zip Code Found';
//         String address =
//             "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}, $zipCode";

//         // Check if zipCode exists in service locations
//         final querySnapshot =
//             await Globals.firestore.collection('service_locations').get();

//         bool isPincodeValid =
//             querySnapshot.docs.any((doc) => doc['zipCode'] == zipCode);

//         selectedLocation.value = isPincodeValid
//             ? address
//             : "We currently do not provide services at your location. We will update it soon.";
//       } else {
//         selectedLocation.value = "Address not found.";
//       }
//     } catch (e) {
//       selectedLocation.value = "Failed to fetch address: $e";
//     }
//   }

//   Future<void> fetchCategories() async {
//     try {
//       final fetchedCategories = await repository.fetchCategories();
//       categoriesList.assignAll(fetchedCategories);

//       // filterCategoriesList.value = fetchedCategories;
//       filterCategoriesList.assignAll(fetchedCategories);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to fetch categories: $e');
//     }
//   }

//   void filterItems(String query) {
//     if (query.isEmpty) {
//       filterproductsList.value = productsList;
//       filterCategoriesList.value = categoriesList;
//     } else {
//       final lowerCaseQuery = query.toLowerCase();

//       // Filter products
//       filterproductsList.value = productsList
//           .where((product) =>
//               product.productName.toLowerCase().contains(lowerCaseQuery))
//           .toList();

//       // Filter categories
//       filterCategoriesList.value = categoriesList
//           .where((category) =>
//               category.categoryName.toLowerCase().contains(lowerCaseQuery))
//           .toList();
//     }
//   }

//   // Update the search results based on the query
//   // void updateSearchResults(String query) {
//   //   final lowerCaseQuery = query.toLowerCase();

//   //   // Filter products and categories based on search text
//   //   filterproductsList.value = productsList
//   //       .where((product) =>
//   //           product.productName.toLowerCase().contains(lowerCaseQuery))
//   //       .toList();

//   //   filterCategoriesList.value = categoriesList
//   //       .where((category) =>
//   //           category.categoryName.toLowerCase().contains(lowerCaseQuery))
//   //       .toList();
//   //   if (query.isEmpty) {
//   //     // Reset to show all products in the selected category if query is empty
//   //     selectedCategoryProducts.assignAll(productsList
//   //         .where((product) =>
//   //             product.categoryId == slectedCategory.value?.categoryId)
//   //         .toList());
//   //   } else {
//   //     // Filter selectedCategoryProducts based on search text
//   //     selectedCategoryProducts.value = selectedCategoryProducts
//   //         .where((product) =>
//   //             product.productName.toLowerCase().contains(lowerCaseQuery))
//   //         .toList();
//   //   }
//   // }

//   void updateSearchResults(String query, String categoryId) {
//     final lowerCaseQuery = query.toLowerCase();

//     if (query.isEmpty) {
//       // If the search field is cleared, show all products for the selected category
//       selectedCategoryProducts.assignAll(productsList
//           .where((product) => product.categoryId == categoryId)
//           .toList());
//     } else {
//       // Filter products based on the search query within the selected category
//       selectedCategoryProducts.assignAll(productsList
//           .where((product) =>
//               product.categoryId == categoryId &&
//               product.productName.toLowerCase().contains(lowerCaseQuery))
//           .toList());
//     }
//   }

//   Future<void> fetchProducts() async {
//     try {
//       final products = await repository.getAllProducts();
//       productsList.assignAll(products);

//       // filterproductsList.value = products;
//       filterproductsList.assignAll(products);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to fetch products: $e');
//     }
//   }

//   Future<void> fetchProductsByCategory(String categoryId) async {
//     try {
//       selectedCategoryProducts.clear();
//       final products = await repository.fetchProductsByCategory(categoryId);
//       selectedCategoryProducts.assignAll(products);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to fetch products: $e');
//     }
//   }

//   Future<void> fetchSingleProductById(String productId) async {
//     try {
//       isLoading.value = true;

//       final ProductModel? product =
//           await repository.fetchSingleProductByCategory(productId);

//       if (product != null) {
//         selectedProducts.value = product;
//         try {
//           slectedCategory.value = categoriesList.firstWhere(
//             (category) => category.categoryId == product.categoryId,
//           );
//         } catch (e) {
//           slectedCategory.value = null;
//           // print("No matching category found: $e");
//         }
//       } else {
//         // print("No Products Found");
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to fetch products: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> fetchRelatedProducts(String categoryId) async {
//     try {
//       final relatedProducts =
//           await repository.fetchProductsByCategory(categoryId);
//       relatedProductsList.assignAll(relatedProducts); // Use separate list
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to fetch related products: $e');
//     }
//   }
// }











// // import 'package:flutter/material.dart';
// // import 'package:geocoding/geocoding.dart';
// // import 'package:geolocator/geolocator.dart';
// // import 'package:get/get.dart';
// // import 'package:vavfoods/globals/globals.dart';

// // import '../data/models/category_model.dart';
// // import '../data/models/product_model.dart';
// // import '../data/repositories/product_repository.dart';

// // class ProductController extends GetxController {
// //   final ProductRepository repository;

// //   ProductController({required this.repository});

// //   var isLoading = false.obs;

// //   var categoriesList = <CategoryModel>[].obs;
// //   var productsList = <ProductModel>[].obs;
// //   // Add a new observable list for related products
// //   var relatedProductsList = <ProductModel>[].obs;

// // //filter
// //   var filterproductsList = <ProductModel>[].obs;
// //   var filterCategoriesList = <CategoryModel>[].obs;

// //   var selectedCategoryProducts = <ProductModel>[].obs;

// //   Rx<ProductModel?> selectedProducts = Rx<ProductModel?>(null);

// //   Rx<CategoryModel?> slectedCategory = Rx<CategoryModel?>(null);

// //   String defaultCategory = "";

// //   RxString selectedLocation = 'Fetching location...'.obs;
// //   // bool isServiceAvailable = false;

// //   var isSetHomeState = false.obs;

// //   String? productId;

// //   // A list of locations to choose from
// //   final List<String> locations = [
// //     'My Home Bhooja',
// //     'Office',
// //     'Friend\'s Place',
// //     'Grandma\'s House',
// //     'Sister\'s Apartment',
// //   ];
// // //search controller
// //   var searchText = ''.obs;
// //   TextEditingController searchController = TextEditingController();
// //   RxBool isOverlayVisible = false.obs;

// //   final Globals globals = Get.put(Globals());

// //   @override
// //   void onInit() {
// //     super.onInit();
// //     fetchCategories();
// //     fetchProducts();
// //     fetchAddress();
// //     searchController.addListener(() {
// //       searchText.value = searchController.text;

// //       // Ensure that you provide a valid categoryId for updateSearchResults
// //       if (slectedCategory.value != null) {
// //         updateSearchResults(
// //             searchController.text, slectedCategory.value!.categoryId);
// //       }
// //     });
// //   }

// //   @override
// //   void onClose() {
// //     searchController.dispose();
// //     super.onClose();
// //   }

// // // Fetches current location and updates selectedLocation with zip code
// //   Future<void> fetchAddress() async {
// //     try {
// //       // Check if location services are enabled
// //       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
// //       if (!serviceEnabled) {
// //         selectedLocation.value = "Location services are disabled.";
// //         return;
// //       }

// //       // Check and request permissions
// //       LocationPermission permission = await Geolocator.checkPermission();
// //       if (permission == LocationPermission.denied ||
// //           permission == LocationPermission.deniedForever) {
// //         permission = await Geolocator.requestPermission();
// //         if (permission == LocationPermission.denied) {
// //           selectedLocation.value = "Location permissions are denied.";
// //           return;
// //         }
// //         if (permission == LocationPermission.deniedForever) {
// //           selectedLocation.value =
// //               "Location permissions are permanently denied. Enable them in settings.";
// //           return;
// //         }
// //       }

// //       // Get current location
// //       Position position = await Geolocator.getCurrentPosition(
// //         desiredAccuracy: LocationAccuracy.high,
// //       );

// //       // Get address details
// //       List<Placemark> placemarks = await placemarkFromCoordinates(
// //         position.latitude,
// //         position.longitude,
// //       );

// //       if (placemarks.isNotEmpty) {
// //         Placemark place = placemarks.first;
// //         String zipCode = place.postalCode ?? 'No Zip Code Found';
// //         String address =
// //             "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}, $zipCode";

// //         // Check if zipCode exists in service locations
// //         final querySnapshot =
// //             await Globals.firestore.collection('service_locations').get();

// //         bool isPincodeValid =
// //             querySnapshot.docs.any((doc) => doc['zipCode'] == zipCode);

// //         if (isPincodeValid) {
// //           selectedLocation.value = address;
// //         } else {
// //           selectedLocation.value =
// //               "We currently do not provide services at your location. We will update it soon.";
// //         }
// //       } else {
// //         selectedLocation.value = "Address not found.";
// //       }
// //     } catch (e) {
// //       selectedLocation.value = "Failed to fetch address: $e";
// //     }
// //   }

// //   // Future<void> fetchAddress() async {
// //   //   try {
// //   //     // Check if location services are enabled
// //   //     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
// //   //     if (!serviceEnabled) {
// //   //       selectedLocation.value = "Location services are disabled.";
// //   //       return;
// //   //     }

// //   //     // Check and request permissions
// //   //     LocationPermission permission = await Geolocator.checkPermission();
// //   //     if (permission == LocationPermission.denied ||
// //   //         permission == LocationPermission.deniedForever) {
// //   //       permission = await Geolocator.requestPermission();
// //   //       if (permission == LocationPermission.denied) {
// //   //         selectedLocation.value = "Location permissions are denied.";
// //   //         return;
// //   //       }
// //   //       if (permission == LocationPermission.deniedForever) {
// //   //         selectedLocation.value =
// //   //             "Location permissions are permanently denied. Enable them in settings.";
// //   //         return;
// //   //       }
// //   //     }

// //   //     // Get current location
// //   //     Position position = await Geolocator.getCurrentPosition(
// //   //       desiredAccuracy: LocationAccuracy.high,
// //   //     );

// //   //     // Get address details
// //   //     List<Placemark> placemarks = await placemarkFromCoordinates(
// //   //       position.latitude,
// //   //       position.longitude,
// //   //     );

// //   //     if (placemarks.isNotEmpty) {
// //   //       Placemark place = placemarks.first;
// //   //       String zipCode = place.postalCode ?? '';

// //   //       // Check if the zip code exists in service_locations
// //   //       checkServiceAvailability(zipCode);

// //   //       if (isServiceAvailable!) {
// //   //         String address =
// //   //             "\${place.name}, \${place.locality}, \${place.administrativeArea}, \${place.country}, \$zipCode";

// //   //         selectedLocation.value = address;
// //   //       } else {
// //   //         selectedLocation.value =
// //   //             "We currently do not provide services at your location. We will update it as soon as possible to provide services at your location.";
// //   //       }
// //   //     } else {
// //   //       selectedLocation.value = "Address not found.";
// //   //     }
// //   //   } catch (e) {
// //   //     selectedLocation.value = "Failed to fetch address: \$e";
// //   //   }
// //   // }

// //   // Future<void> checkServiceAvailability(String zipCode) async {
// //   //   try {
// //   //     print('Checking if pincode \$zipCode exists in service locations...');

// //   //     // Fetch all documents in the 'service_locations' collection
// //   //     final querySnapshot =
// //   //         await Globals.firestore.collection('service_locations').get();

// //   //     for (var doc in querySnapshot.docs) {
// //   //       final data = doc.data();
// //   //       if (data['zipCode'] == zipCode) {
// //   //         print("1111111111${zipCode}");
// //   //         isServiceAvailable = true; // Match found
// //   //       }
// //   //     }
// //   //     isServiceAvailable = false; // No match found
// //   //   } catch (e) {
// //   //     isServiceAvailable = false;
// //   //   }
// //   // }

// // //   // Fetches current location and updates selectedLocation with zip code
// // // Future<void> fetchAddress() async {
// // //   try {
// // //     // Check if location services are enabled
// // //     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
// // //     if (!serviceEnabled) {
// // //       selectedLocation.value = "Location services are disabled.";
// // //       return;
// // //     }

// // //     // Check and request permissions
// // //     LocationPermission permission = await Geolocator.checkPermission();
// // //     if (permission == LocationPermission.denied ||
// // //         permission == LocationPermission.deniedForever) {
// // //       permission = await Geolocator.requestPermission();
// // //       if (permission == LocationPermission.denied) {
// // //         selectedLocation.value = "Location permissions are denied.";
// // //         return;
// // //       }
// // //       if (permission == LocationPermission.deniedForever) {
// // //         selectedLocation.value =
// // //             "Location permissions are permanently denied. Enable them in settings.";
// // //         return;
// // //       }
// // //     }

// // //     // Get current location
// // //     Position position = await Geolocator.getCurrentPosition(
// // //       desiredAccuracy: LocationAccuracy.high,
// // //     );

// // //     // Get address details
// // //     List<Placemark> placemarks = await placemarkFromCoordinates(
// // //       position.latitude,
// // //       position.longitude,
// // //     );

// // //     if (placemarks.isNotEmpty) {
// // //       Placemark place = placemarks.first;
// // //       String zipCode = place.postalCode ?? 'No Zip Code Found';
// // //       String address =
// // //           "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}, $zipCode";

// // //       selectedLocation.value = address;
// // //     } else {
// // //       selectedLocation.value = "Address not found.";
// // //     }
// // //   } catch (e) {
// // //     selectedLocation.value = "Failed to fetch address: $e";
// // //   }
// // // }

// //   // // Fetches current location and updates selectedLocation
// //   // Future<void> fetchAddress() async {
// //   //   try {
// //   //     // Check if location services are enabled
// //   //     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
// //   //     if (!serviceEnabled) {
// //   //       selectedLocation.value = "Location services are disabled.";
// //   //       return;
// //   //     }

// //   //     // Check and request permissions
// //   //     LocationPermission permission = await Geolocator.checkPermission();
// //   //     if (permission == LocationPermission.denied ||
// //   //         permission == LocationPermission.deniedForever) {
// //   //       permission = await Geolocator.requestPermission();
// //   //       if (permission == LocationPermission.denied) {
// //   //         selectedLocation.value = "Location permissions are denied.";
// //   //         return;
// //   //       }
// //   //       if (permission == LocationPermission.deniedForever) {
// //   //         selectedLocation.value =
// //   //             "Location permissions are permanently denied. Enable them in settings.";
// //   //         return;
// //   //       }
// //   //     }

// //   //     // Get the current position
// //   //     Position position = await Geolocator.getCurrentPosition(
// //   //         desiredAccuracy: LocationAccuracy.high);

// //   //     // Convert coordinates to address
// //   //     List<Placemark> placemarks = await placemarkFromCoordinates(
// //   //       position.latitude,
// //   //       position.longitude,
// //   //     );

// //   //     if (placemarks.isNotEmpty) {
// //   //       Placemark place = placemarks.first;
// //   //       selectedLocation.value =
// //   //           "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}, $zipCode";
// //   //     } else {
// //   //       selectedLocation.value = "No address found.";
// //   //     }
// //   //   } catch (e) {
// //   //     selectedLocation.value = "Error occurred: $e";
// //   //   }
// //   // }

// //   Future<void> fetchCategories() async {
// //     try {
// //       final fetchedCategories = await repository.fetchCategories();
// //       categoriesList.assignAll(fetchedCategories);

// //       // filterCategoriesList.value = fetchedCategories;
// //       filterCategoriesList.assignAll(fetchedCategories);
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to fetch categories: $e');
// //     }
// //   }

// //   void filterItems(String query) {
// //     if (query.isEmpty) {
// //       filterproductsList.value = productsList;
// //       filterCategoriesList.value = categoriesList;
// //     } else {
// //       final lowerCaseQuery = query.toLowerCase();

// //       // Filter products
// //       filterproductsList.value = productsList
// //           .where((product) =>
// //               product.productName.toLowerCase().contains(lowerCaseQuery))
// //           .toList();

// //       // Filter categories
// //       filterCategoriesList.value = categoriesList
// //           .where((category) =>
// //               category.categoryName.toLowerCase().contains(lowerCaseQuery))
// //           .toList();
// //     }
// //   }

// //   // Update the search results based on the query
// //   // void updateSearchResults(String query) {
// //   //   final lowerCaseQuery = query.toLowerCase();

// //   //   // Filter products and categories based on search text
// //   //   filterproductsList.value = productsList
// //   //       .where((product) =>
// //   //           product.productName.toLowerCase().contains(lowerCaseQuery))
// //   //       .toList();

// //   //   filterCategoriesList.value = categoriesList
// //   //       .where((category) =>
// //   //           category.categoryName.toLowerCase().contains(lowerCaseQuery))
// //   //       .toList();
// //   //   if (query.isEmpty) {
// //   //     // Reset to show all products in the selected category if query is empty
// //   //     selectedCategoryProducts.assignAll(productsList
// //   //         .where((product) =>
// //   //             product.categoryId == slectedCategory.value?.categoryId)
// //   //         .toList());
// //   //   } else {
// //   //     // Filter selectedCategoryProducts based on search text
// //   //     selectedCategoryProducts.value = selectedCategoryProducts
// //   //         .where((product) =>
// //   //             product.productName.toLowerCase().contains(lowerCaseQuery))
// //   //         .toList();
// //   //   }
// //   // }

// //   void updateSearchResults(String query, String categoryId) {
// //     final lowerCaseQuery = query.toLowerCase();

// //     if (query.isEmpty) {
// //       // If the search field is cleared, show all products for the selected category
// //       selectedCategoryProducts.assignAll(productsList
// //           .where((product) => product.categoryId == categoryId)
// //           .toList());
// //     } else {
// //       // Filter products based on the search query within the selected category
// //       selectedCategoryProducts.assignAll(productsList
// //           .where((product) =>
// //               product.categoryId == categoryId &&
// //               product.productName.toLowerCase().contains(lowerCaseQuery))
// //           .toList());
// //     }
// //   }

// //   Future<void> fetchProducts() async {
// //     try {
// //       final products = await repository.getAllProducts();
// //       productsList.assignAll(products);

// //       // filterproductsList.value = products;
// //       filterproductsList.assignAll(products);
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to fetch products: $e');
// //     }
// //   }

// //   Future<void> fetchProductsByCategory(String categoryId) async {
// //     try {
// //       selectedCategoryProducts.clear();
// //       final products = await repository.fetchProductsByCategory(categoryId);
// //       selectedCategoryProducts.assignAll(products);
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to fetch products: $e');
// //     }
// //   }

// //   Future<void> fetchSingleProductById(String productId) async {
// //     try {
// //       isLoading.value = true;

// //       final ProductModel? product =
// //           await repository.fetchSingleProductByCategory(productId);

// //       if (product != null) {
// //         selectedProducts.value = product;
// //         try {
// //           slectedCategory.value = categoriesList.firstWhere(
// //             (category) => category.categoryId == product.categoryId,
// //           );
// //         } catch (e) {
// //           slectedCategory.value = null;
// //           // print("No matching category found: $e");
// //         }
// //       } else {
// //         // print("No Products Found");
// //       }
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to fetch products: $e');
// //     } finally {
// //       isLoading.value = false;
// //     }
// //   }

// //   Future<void> fetchRelatedProducts(String categoryId) async {
// //     try {
// //       final relatedProducts =
// //           await repository.fetchProductsByCategory(categoryId);
// //       relatedProductsList.assignAll(relatedProducts); // Use separate list
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to fetch related products: $e');
// //     }
// //   }
// // }
