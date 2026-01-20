import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/controllers/cart_controller.dart';
import 'package:vavfoods/controllers/cart_controller_for_cart_screen.dart';
import 'package:vavfoods/controllers/explore_card_controller.dart';
import 'package:vavfoods/presentation/widgets/paraText.dart';
import 'package:vavfoods/presentation/widgets/textfield.dart';

class TipSelectionWidget extends StatefulWidget {
  final ExploreCardController exploreCardController;

  const TipSelectionWidget({Key? key, required this.exploreCardController})
      : super(key: key);

  @override
  _TipSelectionWidgetState createState() => _TipSelectionWidgetState();
}

class _TipSelectionWidgetState extends State<TipSelectionWidget> {
  final TextEditingController tipController = TextEditingController();

  void onTipSelected(double? tip) {
    if (tip == null) {
      // "Other" selected
      setState(() {
        widget.exploreCardController
            .selectOtherTip(); // Indicate that "Other" is selected
      });
    } else {
      // Select a fixed tip and reset "Other"
      widget.exploreCardController.toggleTipSelection(tip);
      setState(() {
        widget.exploreCardController
            .deselectOtherTip(); // Deselect "Other" when a fixed tip is chosen
      });
    }
  }

  void submitCustomTip() {
    double? eneteredTip = double.tryParse(tipController.text);
    if (eneteredTip != null && eneteredTip > 0) {
      widget.exploreCardController.setCustomTip(eneteredTip);
      tipController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TipContainer(
              tip: 10,
              exploreCardController: widget.exploreCardController,
              onSelect: onTipSelected,
            ),
            TipContainer(
              tip: 20,
              exploreCardController: widget.exploreCardController,
              onSelect: onTipSelected,
            ),
            TipContainer(
              tip: 30,
              exploreCardController: widget.exploreCardController,
              onSelect: onTipSelected,
            ),
            TipContainer(
              exploreCardController: widget.exploreCardController,
              other: "Other",
              onSelect: onTipSelected,
            ),
          ],
        ),
        Obx(() {
          // Use Obx to reactively rebuild when isOtherSelected changes
          if (widget.exploreCardController.isOtherSelected.value) {
            return Wrap(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15, bottom: 0),
                  child: CustomTextField(
                    hintText: "Enter Tip",

                    controller: tipController,
                    textInputType:
                        TextInputType.numberWithOptions(decimal: true),
                    inputFormatter: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*'))
                    ],

                    // onSubmitted: (value) {
                    //   double? enteredTip = double.tryParse(value);
                    //   if (enteredTip != null && enteredTip > 0) {
                    //     widget.cartController.toggleTipSelection(enteredTip);
                    //     // setState(() {
                    //     //   tipController.clear(); // Clear the TextField after submission
                    //     // }
                    //     );
                    //   }
                    // },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: submitCustomTip,
                      child: Text("OK"),
                    ),
                  ],
                ),
              ],
            );
          } else {
            return SizedBox(); // Return an empty widget if not selected
          }
        }),
      ],
    );
  }
}

class TipContainer extends StatelessWidget {
  final String? other;
  final double? tip;
  final ExploreCardController exploreCardController;
  final Function(double?) onSelect;

  const TipContainer({
    Key? key,
    this.tip,
    required this.onSelect,
    required this.exploreCardController,
    this.other,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isSelected = exploreCardController.selectedTip.value ==
        (tip ?? 0); // Check if this tip is selected

    return GestureDetector(
      onTap: () => onSelect(
          tip == null ? null : tip), // Pass null if "Other" is selected
      child: Container(
        width: 70,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.secondaryGreen.withOpacity(0.2)
              : AppColors.background,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            width: 1,
            color: isSelected ? AppColors.primaryGreen : Colors.grey,
          ),
        ),
        child: Center(
          child: ParaText(
            textWeight: FontWeight.w600,
            text: other == "Other" ? "Other" : "\$ ${tip?.toStringAsFixed(2)}",
            textColor:
                isSelected ? AppColors.primaryGreen : AppColors.primaryBlack,
          ),
        ),
      ),
    );
  }
}
