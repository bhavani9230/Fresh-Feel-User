import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showOutOfStockBottomSheet(List<String> outOfStockMessages) {
  Get.bottomSheet(
    SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16.0),
            topRight: Radius.circular(16.0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sorry! Insufficient Stock",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: outOfStockMessages.length,
              itemBuilder: (context, index) {
                final details = outOfStockMessages[index].split('|');
                final productName = details[0];
                final imageUrl = details[1];
                final stockMessage = details.length > 2 ? details[2] : "";

                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    productName,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    stockMessage,
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}