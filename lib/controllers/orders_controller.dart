import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:order_tracker_zen/order_tracker_zen.dart';
import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/data/repositories/orders_repository.dart';
import 'package:vavfoods/globals/cart_globals.dart';
import '../data/models/order_model.dart';
import '../data/models/product_model.dart';
import '../data/models/user_address_model.dart';
import '../data/repositories/product_repository.dart';
import '../globals/globals.dart';
import '../presentation/widgets/custom_snackbar.dart';
import '../presentation/widgets/money_load.dart';
import '../presentation/widgets/out_of_stock_sheet.dart';
import '../routes/routes.dart';
import 'address_controller.dart';
import 'cart_controller.dart';
import 'profile_controller.dart';

class OrdersController extends GetxController {
  final CartController cartController;
  final ProfileController userProfile;
  final AddLocationController? addressController;
  final OrdersRepository ordersRepository;
  final ProductRepository productRepository;
  final ExploreCardController exploreCardController;
  final CartControllerForCartScreen cartControllerForCartScreen;

  OrdersController(
      {required this.productRepository,
      required this.cartController,
      required this.userProfile,
      required this.addressController,
      required this.ordersRepository,
      required this.exploreCardController,
      required this.cartControllerForCartScreen});

  var order = Rxn<OrderModel>();
  var orders = <OrderModel>[].obs;
  var isLoading = false.obs;
  var addressMap = <String, UserAddressModel?>{}.obs;
  var loadingAddresses = <String, bool>{}.obs;
  var ordersList = <OrderModel>[].obs;
  Rx<OrderModel?> selectedOrderDetails = Rx<OrderModel?>(null);
  RxList<TrackerData> trackerData = <TrackerData>[].obs;
  StreamSubscription<List<OrderModel>>? ordersStreamSubscription;

  //to fetch the single product details
  final RxMap<String, ProductModel?> productData =
      <String, ProductModel?>{}.obs;

  Rx<OrderStatus> currentOrderStatus = OrderStatus.orderConfirmed.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserOrders();
    fetchUserOrdersHistory();
  }

  // Method to fetch and listen to user orders

  void fetchUserOrders() {
    isLoading.value = true;

    if (Globals.userId != null) {
      try {
        productRepository.fetchUserOrders(Globals.userId!).listen((orderList) {
          orders.value = orderList; // Update the observable list with new data
          isLoading.value = false;
          if (orders.isNotEmpty) {
            fetchAddressById(orders.last.addressId);
            cartController.addressId.value = orders.last.addressId;
          }
        }, onError: (error) {
          isLoading.value = false;
        });
      } catch (e) {
        print("Exception: ${e}");
      }
    }
  }

  Future<void> checkStockAndShowBottomSheet(String id) async {
    final List<String> outOfStockMessages =
        await productRepository.checkStock();

    if (outOfStockMessages.isEmpty) {
      placeOrderAndPay(id);
    } else {
      showOutOfStockBottomSheet(outOfStockMessages);
    }
  }

  Future<void> placeOrderAndPay(String id) async {
    final paymentIntentClientSecret = await productRepository.initPayment(
        email: userProfile.email.value,
        amount: exploreCardController.totalAmount);

    if (paymentIntentClientSecret != null) {
      // Initialize the payment sheet
      try {
        await Stripe.instance.initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: paymentIntentClientSecret,
            merchantDisplayName: "Vav Foods",
          ),
        );
        try {
          await Stripe.instance.presentPaymentSheet();
          await orderConfirm(
            Globals.userId!,
            id,
          );
          exploreCardController.resetDeliveryAndTip();
        } catch (e) {
          print(e);
        }
      } catch (e) {
        // Handle errors that occur during initialization or payment
        if (e is StripeException) {
          print("Payment failed: ${e.error.localizedMessage}");
        } else {
          print("Error initializing or presenting payment sheet: $e");
        }
      }
    } else {
      print("Payment initialization failed");
    }
  }

  // Future<void> orderConfirm(
  //   String userId,
  //   String address,
  // ) async {
  //   try {
  //     // print(
  //     //     "/////////////////////////////////////////////////////////////$userId");
  //
  //     String result = await productRepository.saveOrder(
  //         userId,
  //         cartController.cartItems,
  //         address,
  //         cartController.totalAmount,
  //         cartController.totalTip.value,
  //         cartController.taxAmount.value,
  //         cartController.cartAmount.value,
  //         cartController.deliveryHandling.value,
  //         cartController.expressDelivery.value,
  //         cartController.isExpressDelivery.value,
  //         cartController.selectedInstructions.value);
  //     if (result == 'Success') {
  //       for (var item in cartController.cartItems) {
  //         await productRepository.removeItemFromCart(item.cartId);
  //       }
  //       cartController.cartItems
  //           .removeWhere((item) => cartController.cartItems.contains(item));
  //       update();
  //
  //       Get.toNamed(Routes.orderConfirmation);
  //     } else {
  //       // Handle failure
  //       print("Failed to place order: $result");
  //     }
  //   } catch (e) {
  //     // Error handling if there's an exception
  //     print("Error in order placement: $e");
  //   }
  // }

  Future<void> orderConfirm(
    String userId,
    String address,
  ) async {
    // Introduce a loading state variable (if using state management like GetX, this can be reactive)
    bool isLoading = true;
    update(); // Update state to show loading

    try {
      // Display loading indicator
      Get.dialog(const Center(
        child: MoneyLoad(),
      ));
      // cartController.customInstruction.value =
      //     cartControllerForCartScreen.customInstruction.value;

      String result = await productRepository.saveOrder(
          userId,
          CartGlobals.cartItems,
          address,
          exploreCardController.totalAmount,
          exploreCardController.totalTip.value,
          cartController.taxAmount.value,
          exploreCardController.totalAmount -
              exploreCardController.totalTip.value -
              exploreCardController.expressDelivery.value,
          cartController.deliveryHandling.value,
          exploreCardController.expressDelivery.value,
          exploreCardController.isExpressDelivery.value,
          cartControllerForCartScreen.selectedInstructions.value.toString());

      if (result == 'Success') {
        for (var item in CartGlobals.cartItems) {
          await productRepository.removeItemFromCart(item.cartId);
        }
        CartGlobals.cartItems
            .removeWhere((item) => CartGlobals.cartItems.contains(item));

        CartGlobals.productCartData.clear();
        update();
        exploreCardController.selectOtherTip();
        await exploreCardController.fetchCartItems();

        // Dismiss loading dialog before navigating
        Get.back();

        // Navigate to the order confirmation screen
        Get.offNamed(Routes.orderConfirmation);
      } else {
        // Handle failure, dismiss loading
        Get.back();
        print("Failed to place order: $result");
      }
    } catch (e) {
      // Error handling if there's an exception
      // Dismiss loading dialog
      Get.back();
      print("Error in order placement: $e");
    } finally {
      // Reset loading state (if used with state management)
      isLoading = false;
      update();
    }
  }

  Future<UserAddressModel?> fetchAddressById(String addressId) async {
    try {
      final address = await productRepository.fetchAddressById(addressId);
      cartController.selectedAddress.value =
          "${address!.state}, ${address.city}, ${address.street}, ${address.landmark}, ${address.platNo}, ${address.zipCode}, ${address.contactNo}";
    } catch (e) {
      print(e);
    }
    return null;
  }

  //fetch orders by based on the orders history
  void fetchUserOrdersHistory() {
    isLoading.value = true;

    // Start listening to the stream of user orders
    ordersStreamSubscription = ordersRepository.fetchUserOrdersHistory().listen(
      (fetchOrders) {
        if (fetchOrders.isNotEmpty) {
          ordersList.value = fetchOrders;

          // Fetch addresses for each order dynamically
          for (var order in fetchOrders) {
            fetchUserAddressById(order.addressId);
          }
        } else {
          print("No orders found");
          ordersList.clear();
        }
        isLoading.value = false;
      },
      onError: (e) {
        Get.snackbar("Error", "Error in fetching orders: $e");
        isLoading.value = false;
      },
    );
  }

  //fetch the products

  Future<ProductModel?> getProductById(String productId) async {
    if (productId.isEmpty) {
      return null;
    }

    // Check cache first
    if (productData.containsKey(productId)) {
      return productData[productId];
    }

    try {
      // Fetch product if not in cache
      ProductModel? product = await ordersRepository.getProductById(productId);
      if (product != null) {
        productData[productId] = product; // Store in cache
        // print("Product Name: ${product.productName}");
      } else {
        print("Product not found");
      }
      return product;
    } catch (e) {
      print("Error in fetching the order product details: $e");
      return null;
    }
  }

  Future<void> fetchUserAddressById(String addressId) async {
    if (addressId.isEmpty || addressMap.containsKey(addressId)) return;

    loadingAddresses[addressId] = true;
    update();
    try {
      UserAddressModel? address =
          await ordersRepository.fetchUserAddressById(addressId);
      addressMap[addressId] = address;
    } catch (e) {
      print("Error in fetching the order address details: $e");
    } finally {
      loadingAddresses[addressId] = false;
      update();
    }
  }

  Future<void> fetchSingleOrderFromFirebase(String orderId) async {
    isLoading.value = true;

    try {
      print("Fetching order with ID: $orderId");
      final OrderModel? order =
          await ordersRepository.fetchSingleOrderFromFirebase(orderId);

      if (order != null) {
        print("Order fetched successfully: ${order.orderStatus}");
        selectedOrderDetails.value = order;
        // Update trackerData based on the fetched order details
        updateTrackerData(order);
      } else {
        print("Order with ID $orderId not found.");
      }
    } catch (e) {
      print("Error fetching single order details with ID $orderId: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Stream<List<OrderModel>> fetchOrderStatusStream(OrderStatus status) async* {
    try {
      // Call the repository method that returns a stream
      yield* ordersRepository.fetchOrderStatusStream(status);
    } catch (e) {
      print("Error in fetching orders with status $status: $e");
      yield []; // Emit an empty list in case of an error
    }
  }

  Future<void> cancelOrders(String orderId) async {
    try {
      var result = await ordersRepository.cancelOrder(orderId, Globals.userId!);
      if (result == true) {
        CustomToast.showSuccess('Order Cancelled');
        Navigator.pop(Get.context!);
      } else {
        CustomToast.showError('Something went wrong');
      }
    } catch (e) {
      print("Error in canceling order: $e");
    }
  }
/*

  void updateTrackerData(OrderModel order) {
    final List<TrackerData> data = [];

    if (order.orderStatus == OrderStatus.cancelled) {
      data.add(
        TrackerData(
          title: "Order Cancelled",
          date: Globals.formatTimestamp(order.updatedAt),
          tracker_details: [
            TrackerDetails(
              title: "Your order was cancelled.",
              datetime: Globals.formatTimestamp(order.updatedAt),
            ),
          ],
        ),
      );
    } else {
      data.add(
        TrackerData(
          title: "Order Placed",
          date: Globals.formatTimestamp(order.createdAt),
          tracker_details: [
            TrackerDetails(
              title: "Your order was placed",
              datetime: Globals.formatTimestamp(order.createdAt),
            ),
          ],
        ),
      );

      if (order.orderStatus.index >= OrderStatus.outForDelivery.index) {
        data.add(
          TrackerData(
            title: "Order Shipped",
            date: Globals.formatTimestamp(order.updatedAt),
            tracker_details: [
              TrackerDetails(
                title: "Your order was shipped",
                datetime: Globals.formatTimestamp(order.updatedAt),
              ),
            ],
          ),
        );
      }

      if (order.orderStatus == OrderStatus.delivered) {
        data.add(
          TrackerData(
            title: "Order Delivered",
            date: Globals.formatTimestamp(order.updatedAt),
            tracker_details: [
              TrackerDetails(
                title: "You received your order",
                datetime: Globals.formatTimestamp(order.updatedAt),
              ),
            ],
          ),
        );
      }
    }

    // Assign and refresh trackerData to trigger UI update
    trackerData.assignAll(data);
    trackerData.refresh();
  }
 */

  void updateTrackerData(OrderModel order) {
    // Update the currentOrderStatus with the latest status of the order
    currentOrderStatus.value = order.orderStatus;

    final List<TrackerData> data = [];

    // Based on the order status, add steps to the tracker
    if (order.orderStatus == OrderStatus.cancelled) {
      data.add(
        TrackerData(
          title: "Order Cancelled",
          date: Globals.formatTimestamp(order.updatedAt),
          tracker_details: [
            TrackerDetails(
              title: "Your order was cancelled.",
              datetime: Globals.formatTimestamp(order.updatedAt),
            ),
          ],
        ),
      );
    } else {
      data.add(
        TrackerData(
          title: "Order Placed",
          date: Globals.formatTimestamp(order.createdAt),
          tracker_details: [
            TrackerDetails(
              title: "Your order was placed",
              datetime: Globals.formatTimestamp(order.createdAt),
            ),
          ],
        ),
      );
      if (order.orderStatus.index >= OrderStatus.packed.index) {
        data.add(
          TrackerData(
            title: "Order Packed",
            date: Globals.formatTimestamp(order.updatedAt),
            tracker_details: [
              TrackerDetails(
                title: "Your order is packed and ready for shipping.",
                datetime: Globals.formatTimestamp(order.updatedAt),
              ),
            ],
          ),
        );
      }
      if (order.orderStatus.index >= OrderStatus.outForDelivery.index) {
        data.add(
          TrackerData(
            title: "Out for Delivery",
            date: Globals.formatTimestamp(order.updatedAt),
            tracker_details: [
              TrackerDetails(
                title: "Your Order Was Out for Delivery",
                datetime: Globals.formatTimestamp(order.updatedAt),
              ),
            ],
          ),
        );
      }

      if (order.orderStatus == OrderStatus.delivered) {
        data.add(
          TrackerData(
            title: "Order Delivered",
            date: Globals.formatTimestamp(order.updatedAt),
            tracker_details: [
              TrackerDetails(
                title: "You received your order",
                datetime: Globals.formatTimestamp(order.updatedAt),
              ),
            ],
          ),
        );
      }
    }

    if (order.orderStatus == OrderStatus.returned) {
      data.add(
        TrackerData(
          title: "Order Returned",
          date: Globals.formatTimestamp(order.updatedAt),
          tracker_details: [
            TrackerDetails(
              title: "Your order has been returned.",
              datetime: Globals.formatTimestamp(order.updatedAt),
            ),
          ],
        ),
      );
    }

    // Assign and refresh trackerData to trigger UI update
    trackerData.assignAll(data);
    trackerData.refresh();
  }

  void listenToOrderUpdates(String orderId) {
    Globals.firestore
        .collection('orders') // Your Firestore collection name
        .doc(orderId)
        .snapshots()
        .listen((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        OrderModel order =
            OrderModel.fromMap(snapshot.data() as Map<String, dynamic>);
        updateTrackerData(order);
      }
    });
  }
  OrderModel fetchOrderWithOrderId(String orderId) {
    try {
      // Search for the order in the user orders list
      OrderModel order = orders.firstWhere(
        (order) => order.orderId == orderId,
      );

      // If the order is found, return it
      return order;
    } catch (e) {
      CustomToast.showError('Order with ID $orderId not found');
      // If no order is found, throw an exception
      throw Exception('Order with ID $orderId not found');
    }
  }
  @override
  void onClose() {
    ordersStreamSubscription?.cancel();
    super.onClose();
  }
}
