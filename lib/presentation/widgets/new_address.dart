import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/constants/responsive.dart';
import 'package:vavfoods/presentation/widgets/inkwell_button.dart';
import 'package:vavfoods/presentation/widgets/mytext.dart';

class NewAddressBottomSheet extends StatefulWidget {
  const NewAddressBottomSheet({super.key});

  @override
  State<NewAddressBottomSheet> createState() => _NewAddressBottomSheetState();
}

class _NewAddressBottomSheetState extends State<NewAddressBottomSheet> {
  RxString isSelected = 'Home'.obs;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.symmetric(vertical: 20.0),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
        ),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Positioned(
                  top: 8,
                  right: 12,
                  child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(Icons.clear),
                    color: AppColors.primaryBlack,
                    iconSize: 30.0,
                  )),
              Padding(
                padding: const EdgeInsets.all(22.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    HeadText(
                      text: 'New Address',
                      textWeight: FontWeight.w700,
                      textColor: AppColors.primaryBlack,
                      textSize: 20,
                    ),
                    const SizedBox(
                      height: 10.0,
                    ),
                    const Divider(),
                    const SizedBox(
                      height: 13.0,
                    ),
                    Obx(
                      () => SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      isSelected.value = 'Home';
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: isSelected.value == 'Home'
                                            ? AppColors.TertiaryGreen
                                            : Colors.grey[300],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.home,
                                            size: 16,
                                            color: isSelected.value == 'Home'
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            'Home',
                                            style: TextStyle(
                                              color: isSelected.value == 'Home'
                                                  ? Colors.white
                                                  : Colors.grey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      isSelected.value = 'Work';
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: isSelected.value == 'Work'
                                            ? AppColors.TertiaryGreen
                                            : Colors.grey[300],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.work,
                                            size: 16,
                                            color: isSelected.value == 'Work'
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            'Work',
                                            style: TextStyle(
                                              color: isSelected.value == 'Work'
                                                  ? Colors.white
                                                  : Colors.grey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      isSelected.value = 'Other';
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: isSelected.value == 'Other'
                                            ? AppColors.TertiaryGreen
                                            : Colors.grey[300],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.location_on,
                                            size: 16,
                                            color: isSelected.value == 'Other'
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            'Other',
                                            style: TextStyle(
                                              color: isSelected.value == 'Other'
                                                  ? Colors.white
                                                  : Colors.grey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Obx(
                      () => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          children: [
                            TextField(
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              decoration: InputDecoration(
                                labelText: isSelected.value == 'Work'
                                    ? 'Office Name'
                                    : 'Address Title',
                                // hintText: 'Home',
                                alignLabelWithHint:
                                    true, // Ensures label stays at the top
                                labelStyle: TextStyle(
                                  color: AppColors
                                      .secondaryBlack, // Black color for label
                                ),
                                hintStyle: TextStyle(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when not focused
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when focused
                                ),
                              ),
                              cursorColor: AppColors
                                  .secondaryBlack, // Black cursor color
                            ),
                            const SizedBox(
                              height: 1.0,
                            ),
                            TextField(
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              decoration: InputDecoration(
                                labelText: 'Name Surname',
                                // hintText: 'Sherlock Holmes',
                                alignLabelWithHint:
                                    true, // Ensures label stays at the top
                                labelStyle: TextStyle(
                                  color: AppColors
                                      .secondaryBlack, // Black color for label
                                ),
                                hintStyle: TextStyle(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when not focused
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when focused
                                ),
                              ),
                              cursorColor: AppColors
                                  .secondaryBlack, // Black cursor color
                            ),
                            const SizedBox(
                              height: 10.0,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 1.0,
                                      ),
                                      HeadText(
                                        text: 'Phone',
                                        textColor: AppColors.secondaryBlack,
                                        textWeight: FontWeight.w600,
                                        textSize: 13.0,
                                      ),
                                      IntlPhoneField(
                                        decoration: InputDecoration(
                                          labelText: '',
                                          labelStyle: TextStyle(
                                            color: AppColors.secondaryBlack,
                                          ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors.secondaryBlack,
                                            ),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors.secondaryBlack,
                                            ),
                                          ),
                                        ),
                                        initialCountryCode:
                                            'US', // Example: 'TR' for Turkey
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: DropdownButtonFormField(
                                    style:
                                        const TextStyle(fontWeight: FontWeight.bold),
                                    decoration: InputDecoration(
                                      labelText: 'Province',
                                      alignLabelWithHint: true,
                                      labelStyle: TextStyle(
                                        color: AppColors
                                            .secondaryBlack, // Black color for label
                                      ),
                                      hintStyle: TextStyle(
                                          color: AppColors.primaryBlack,
                                          fontWeight: FontWeight.w600),
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: AppColors.secondaryBlack,
                                        ), // Black underline when not focused
                                      ),
                                      focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: AppColors.secondaryBlack,
                                        ), // Black underline when focused
                                      ),
                                    ),
                                    items: ['London']
                                        .map((String value) => DropdownMenuItem(
                                              value: value,
                                              child: HeadText(
                                                text: value,
                                                textColor:
                                                    AppColors.primaryBlack,
                                                textWeight: FontWeight.w600,
                                                textSize: 16.0,
                                              ),
                                            ))
                                        .toList(),
                                    onChanged: (_) {},
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: TextField(
                                    style:
                                        const TextStyle(fontWeight: FontWeight.bold),
                                    decoration: InputDecoration(
                                      labelText: 'Zip Code',
                                      // hintText: '340000',
                                      alignLabelWithHint:
                                          true, // Ensures label stays at the top
                                      labelStyle: TextStyle(
                                        color: AppColors
                                            .secondaryBlack, // Black color for label
                                      ),
                                      hintStyle: TextStyle(
                                          color: AppColors.primaryBlack,
                                          fontWeight: FontWeight.w600),
                                      enabledBorder: const UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black,
                                          width: 0.6,
                                        ), // Black underline when not focused
                                      ),
                                      focusedBorder: const UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.black,
                                          width: 0.6,
                                        ), // Black underline when focused
                                      ),
                                    ),
                                    cursorColor: AppColors
                                        .secondaryBlack, // Black cursor color
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 1.0,
                            ),
                            DropdownButtonFormField(
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              decoration: InputDecoration(
                                labelText: 'District',
                                alignLabelWithHint: true,
                                labelStyle: TextStyle(
                                  color: AppColors
                                      .secondaryBlack, // Black color for label
                                ),
                                hintStyle: TextStyle(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when not focused
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when focused
                                ),
                              ),
                              items: ['Marylebone']
                                  .map((String value) => DropdownMenuItem(
                                        value: value,
                                        child: HeadText(
                                          text: value,
                                          textColor: AppColors.primaryBlack,
                                          textWeight: FontWeight.w600,
                                          textSize: 16.0,
                                        ),
                                      ))
                                  .toList(),
                              onChanged: (_) {},
                            ),
                            // ),
                            const SizedBox(
                              height: 1.0,
                            ),
                            TextField(
                              maxLines: 3,
                              style: const TextStyle(fontWeight: FontWeight.bold),

                              decoration: InputDecoration(
                                labelText: 'Address',
                                // hintText: '221 Baker St, Marylebone',
                                alignLabelWithHint:
                                    true, // Ensures label stays at the top
                                labelStyle: TextStyle(
                                  color: AppColors
                                      .secondaryBlack, // Black color for label
                                ),
                                hintStyle: TextStyle(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when not focused
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.secondaryBlack,
                                  ), // Black underline when focused
                                ),
                              ),
                              cursorColor: AppColors
                                  .secondaryBlack, // Black cursor color
                            ),
                            const SizedBox(height: 24),
                            InkWellButton(
                              text: 'Add',
                              onPressed: () {},
                            ),
                            const SizedBox(height: 6),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildOption(String type, IconData icon, Color activeColor) {
    String selectedType = 'Home';
    final bool isSelected = selectedType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            const SizedBox(width: 8),
            Text(
              type,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
