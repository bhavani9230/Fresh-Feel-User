import 'package:flutter/material.dart';
import 'package:vavfoods/constants/app_colors.dart';

class HeadText extends StatefulWidget {
  const HeadText({
    super.key,
    required this.text,
    this.textSize,
    this.textColor,
    this.textWeight,
    this.textFontStyle,
    this.textHeight,
    this.textAlign,
    this.isTextOverflow,
    this.overflow,
    this.maxLines,
    this.letterSpacing,
    this.decoration,
  });
  final String text;
  final double? textSize;
  final Color? textColor;
  final FontWeight? textWeight;
  final FontStyle? textFontStyle;
  final double? textHeight;
  final TextAlign? textAlign;
  final bool? isTextOverflow;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? letterSpacing;
  final String? fontfamily = "Quicksand";
  final TextDecoration? decoration;

  @override
  State<HeadText> createState() => _HeadTextState();
}

class _HeadTextState extends State<HeadText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      textAlign: widget.textAlign,
      style: TextStyle(
          // height: widget.textHeight,
          fontFamily: widget.fontfamily,
          fontSize: widget.textSize ?? 11,
          letterSpacing: widget.letterSpacing,
          color: widget.textColor ?? AppColors.primaryBlack,
          fontWeight: widget.textWeight ?? FontWeight.w500,
          decoration: widget.decoration,
          fontStyle: widget.textFontStyle,
          overflow:
              (widget.isTextOverflow ?? true) ? TextOverflow.ellipsis : null),
    );
  }
}
