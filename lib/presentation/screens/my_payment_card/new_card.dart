
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';

import '../../../constants/app_colors.dart';
import '../../widgets/label_textfield.dart';
import '../../widgets/mytext.dart';

void showNewCardBottomSheet(BuildContext context) {
  bool isCvvHidden = true; // Track CVV visibility

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Container(
            height: MediaQuery.of(context).size.height / 1.8,
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          HeadText(
                            text: "New Card",
                            textSize: 20,
                            textAlign: TextAlign.center,
                            textColor: AppColors.primaryBlack,
                            textWeight: FontWeight.w700,
                          ),
                          Divider(),
                          SizedBox(height: 16),
                          LabelTextfield(
                            labelText: "Cardholder Name",
                            controller: TextEditingController(),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Cardholder name is required';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 16),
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
                                'assets/images/mastercard.png',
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
                                  labelText: 'Expiry Date (MM/YY)',
                                  textInputType: TextInputType.datetime,
                                  cursorColor: AppColors.primaryGreen,
                                  inputFormatter: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9/]')),
                                    LengthLimitingTextInputFormatter(5),
                                    TextInputFormatter.withFunction((oldValue, newValue) {
                                      final text = newValue.text;
                                    
                                      if (text.length == 2 && !text.contains('/')) {
                                        return TextEditingValue(
                                          text: '$text/',
                                          selection: TextSelection.collapsed(offset: 3),
                                        );
                                      }
                                      return newValue;
                                    }),
                                  ],
                                  textStyle: TextStyle(color: AppColors.secondaryBlack),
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
                                  textStyle: TextStyle(color: AppColors.secondaryBlack),
                                  isObsecre: isCvvHidden,
                                  obscureCharacter: '*',
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      isCvvHidden
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: AppColors.primaryBlack,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        isCvvHidden = !isCvvHidden;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 24),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: InkWellButton(
                                text: 'Add',
                                onPressed: () {
                                  // Add card functionality here
                                },
                              ),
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
    },
  );
}

