import 'package:get/get.dart';
import 'package:vavfoods/data/repositories/product_repository.dart';

import '../data/models/ticket_model.dart';
import '../globals/globals.dart';

class TicketsController extends GetxController {
  final ProductRepository productRepository;
  TicketsController({required this.productRepository});

  var userTickets = <TicketModel>[].obs;
  var filteredTickets = <TicketModel>[].obs;

  var isDropdownOpen = false.obs;

  var selectedTicketsType = 'All'.obs;

  var ordersWithTickets = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserTickets();
  }

  void toggleDropdown() {
    isDropdownOpen.value = !isDropdownOpen.value;
  }

  void applyFilter() {
    if (selectedTicketsType.value == 'General Tickets') {
      getGeneralTickets();
    } else if (selectedTicketsType.value == "Order Tickets") {
      filteredTickets.assignAll(userTickets
              .where((ticket) => ticket.orderId != null && ticket.orderId != '')
              .toList() ??
          []);
    } else {
      filteredTickets.assignAll(userTickets ?? []);
    }
  }

  void fetchOrdersWithTickets() {
    // Clear the existing ordersWithTickets set
    ordersWithTickets.clear();

    // Loop through the userTickets and add non-null/non-empty orderIds to the set
    for (var ticket in userTickets) {
      if (ticket.orderId != null && ticket.orderId!.isNotEmpty) {
        ordersWithTickets
            .add(ticket.orderId!); // Add to the set, ensuring uniqueness
      }
    }

    // Optionally, you can print or debug the ordersWithTickets set to verify the result
    print('???????????????? $ordersWithTickets');
  }

  Future<void> fetchUserTickets() async {
    try {
      userTickets.clear();
      userTickets.value =
          await productRepository.fetchTicketsByUserId(Globals.userId!);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load tickets for user $e');
    }
  }

  List<TicketModel> getFilteredTicketsByOrderId(String orderId) {
    // Filter tickets based on the given orderId

    filteredTickets.assignAll(
        userTickets.where((ticket) => ticket.orderId == orderId).toList());

    // Sort the filtered tickets by date (closedDate if available, otherwise createdDate)
    filteredTickets.sort((a, b) {
      final aDate = a.closedDate ?? a.createdDate;
      final bDate = b.closedDate ?? b.createdDate;
      return bDate.compareTo(aDate); // Descending order
    });

    return filteredTickets;
  }

  void getGeneralTickets() {
    // Filter tickets where orderId is null or missing
    filteredTickets.assignAll(userTickets
            .where(
                (ticket) => ticket.orderId == null || ticket.orderId!.isEmpty)
            .toList() ??
        []);

    // Optionally, you can sort the filtered tickets if required
    filteredTickets.sort((a, b) {
      final aDate = a.closedDate ?? a.createdDate;
      final bDate = b.closedDate ?? b.createdDate;
      return bDate.compareTo(aDate); // Descending order
    });
  }
}