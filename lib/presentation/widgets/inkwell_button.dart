import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/responsive.dart';
import 'mytext.dart';

class InkWellButton extends StatefulWidget {
  final String text;
  final Function() onPressed;
  final Widget? child;
  const InkWellButton(
      {super.key, required this.text, required this.onPressed, this.child});

  @override
  State<InkWellButton> createState() => _InkWellButtonState();
}

class _InkWellButtonState extends State<InkWellButton> {
  @override
  Widget build(BuildContext context) {
    // Calculate the width dynamically based on the device
    double buttonWidth = Responsive.isMobile(context)
        ? MediaQuery.of(context).size.width *
            0.82 // 90% of screen width for mobile
        : Responsive.isMobileLarge(context)
            ? MediaQuery.of(context).size.width * 0.85 // 85% for mobile-large
            : Responsive.isTablet(context)
                ? MediaQuery.of(context).size.width * 0.8 // 80% for tablets
                : 400; // Fixed width for desktops

    return Container(
      height: 57,
      width: buttonWidth, // Dynamically set the width
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () {
          widget.onPressed();
        },
        child: Center(
          child: HeadText(
            text: widget.text,
            textColor: Colors.white,
            textSize: 20,
          ),
        ),
      ),
    );
  }
}
