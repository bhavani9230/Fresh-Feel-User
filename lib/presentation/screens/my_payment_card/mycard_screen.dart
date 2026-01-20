import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vavfoods/routes/routes.dart';
import '../../../constants/app_colors.dart';
import '../../widgets/mytext.dart';
import 'edit_card.dart';
import 'new_card.dart';

class MycardScreen extends StatefulWidget {
  const MycardScreen({super.key});

  @override
  State<MycardScreen> createState() => _MycardScreenState();
}

class _MycardScreenState extends State<MycardScreen> {
  final List<Map<String, String>> cardData = [
    {
      "cardType": "MasterCard",
      "cardNumber": "5282 **** **** 8342",
      "cardImage": "assets/images/mastercard.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: HeadText(
          text: 'My Card',
          textColor: AppColors.primaryBlack,
          textWeight: FontWeight.w700,
          textSize: 20,
          textHeight: 18,
        ),
        actions: [
          IconButton(
            onPressed: () {
              showNewCardBottomSheet(context);
            },
            iconSize: 35,
            icon: Icon(
              Icons.add,
              color: AppColors.primaryBlack,
            ),
          ),
        ],
        centerTitle: true,
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: cardData.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/my_payment_card.jpg',
                        height: 200.0,
                      ),
                      const SizedBox(height: 30),
                      HeadText(
                        text: "No Saved Card",
                        textColor: AppColors.primaryBlack,
                        textWeight: FontWeight.w700,
                        textSize: 20,
                        textHeight: 27,
                      ),
                      const SizedBox(height: 15),
                      HeadText(
                        text:
                            "You can save your card \ninfo to make purchases easier, faster.",
                        textColor: AppColors.secondaryBlack,
                        textWeight: FontWeight.w500,
                        textSize: 16,
                        textHeight: 21,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: cardData.length,
                itemBuilder: (context, index) {
                  final card = cardData[index];
                  return Container(
                    child: ListTile(
                        onTap: () {},
                        leading: Image.asset(card['cardImage']!),
                        title: HeadText(
                          text: card['cardType']!,
                          textSize: 16.8,
                          textWeight: FontWeight.w500,
                          textColor: AppColors.primaryBlack,
                        ),
                        subtitle: HeadText(
                          text: card['cardNumber']!,
                          textSize: 12,
                          textColor: AppColors.secondaryBlack,
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            showEditCardBottomSheet(context);
                          },
                          icon: Icon(Icons.chevron_right,
                              color: AppColors.primaryBlack),
                        )),
                  );
                },
              ),
      ),
    );
  }
}
