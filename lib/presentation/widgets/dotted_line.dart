import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class DottedLine extends StatelessWidget {
  final double lineLength;
  final double lineSpacing;

  const DottedLine({
    required this.lineLength,
    required this.lineSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double containerWidth = constraints.maxWidth;
        int numDots = (containerWidth / (lineLength + lineSpacing)).floor();

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(
            numDots,
            (index) => Container(
              margin: EdgeInsets.only(right: lineSpacing),
              width: lineLength,
              height: 1,
              color: AppColors.tertiary,
            ),
          ),
        );
      },
    );
  }
}
