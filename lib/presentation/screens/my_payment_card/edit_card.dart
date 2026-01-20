import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constants/app_colors.dart';
import '../../widgets/inkwell_button.dart';
import '../../widgets/label_textfield.dart';
import '../../widgets/mytext.dart';
import '../../widgets/paraText.dart';

void showEditCardBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        height: MediaQuery.of(context).size.height / 1.8,
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      HeadText(
                        text: "Edit Card",
                        textSize: 20,
                        textAlign: TextAlign.center,
                        textColor: AppColors.primaryBlack,
                        textWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 16),
                      Divider(),
                      LabelTextfield(
                        labelText: 'Card Number',
                        cursorColor: AppColors.primaryBlack,
                        prefix: Icons.credit_card,
                        textInputType: TextInputType.number,
                        inputFormatter: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                        ],
                        textStyle: TextStyle(color: AppColors.secondaryBlack),
                        suffixIcon: IconButton(
                          icon: Image.asset(
                            'assets/images/master.png',
                            width: 24,
                            height: 24,
                          ),
                          onPressed: () {}, // No action needed
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: LabelTextfield(
                              labelText: 'Expiry Date',
                              textInputType: TextInputType.datetime,
                              cursorColor: AppColors.primaryGreen,
                              inputFormatter: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'[0-9/]')),
                                LengthLimitingTextInputFormatter(5),
                              ],
                              textStyle:
                                  TextStyle(color: AppColors.secondaryBlack),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: LabelTextfield(
                              labelText: 'CVV',
                              textInputType: TextInputType.number,
                              cursorColor: AppColors.primaryBlack,
                              inputFormatter: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(3),
                              ],
                              textStyle:
                                  TextStyle(color: AppColors.secondaryBlack),
                              isObsecre: true, // Set to true to obscure input
                              obscureCharacter:
                                  '*', // You can change this to any character you want
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 30),
                          child: InkWellButton(
                            text: 'Add',
                            onPressed: () {
                              // Add card functionality here
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextButton(
                        onPressed: () {},
                        child: ParaText(
                          text: "Remove",
                          textSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 12,
                  child: IconButton(
                    color: AppColors.primaryBlack,
                    icon: Icon(Icons.close),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
