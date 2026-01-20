import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vavfoods/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final TextAlignVertical? textalignVertical;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final Color? cursorColor;
  final IconData? prefix;
  final IconButton? suffixIcon;
  final String? hintText;
  final Widget? labelText;
  bool? isObsecre;
  bool? focus;
  bool? enabled;
  bool? readOnly;
  final TextInputType? textInputType;
  final List<TextInputFormatter>? inputFormatter;
  final FormFieldValidator<String>? validator;
  void Function(String)? onChanged;
  String? errorText; // Optional errorText property
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? disabledBorder;
  final int? maxlength;
  final VoidCallback? onTap;
  final TextStyle? textStyle;

  // Add a new FocusNode parameter
  final FocusNode? focusNode;
  final VoidCallback? onFieldSubmitted;

  CustomTextField({
    super.key,
    this.textalignVertical,
    this.contentPadding,
    this.controller,
    this.cursorColor,
    this.prefix,
    this.suffixIcon,
    this.hintText,
    this.isObsecre = false,
    this.enabled = true,
    this.textInputType,
    this.validator,
    this.inputFormatter,
    this.onChanged,
    this.errorText, // Initialize errorText
    this.labelText,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.disabledBorder,
    this.maxlength,
    this.focus = false,
    this.readOnly,
    this.onTap,
    this.textStyle,
    this.focusNode, // Accept focusNode from the parent
    this.onFieldSubmitted,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextFormField(
        cursorColor: widget.cursorColor ?? AppColors.secondaryBlack,
        style: widget.textStyle ?? const TextStyle(fontFamily: "Quicksand"),
        onTap: widget.onTap ?? () {},
        readOnly: widget.readOnly ?? false,
        autofocus: widget.focus ?? false,
        maxLength: widget.maxlength,
        inputFormatters: widget.inputFormatter,
        keyboardType: widget.textInputType,
        enabled: widget.enabled,
        controller: widget.controller,
        obscureText: widget.isObsecre ?? false,
        validator: widget.validator,
        onChanged: widget.onChanged,
        textAlignVertical: widget.textalignVertical,
        focusNode: widget.focusNode,
        onFieldSubmitted: (_) {
          widget.onFieldSubmitted?.call();
        },
        decoration: InputDecoration(
          suffixIcon: widget.suffixIcon,
          hintText: widget.hintText,
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: Colors.white, // Subtle background
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16), // Compact spacing
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey, width: 0.7),
            borderRadius: BorderRadius.circular(6), // Border radius set to 6
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryGreen, width: 1),
            borderRadius: BorderRadius.circular(6), // Border radius set to 6
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.redColor, width: 1),
            borderRadius: BorderRadius.circular(6), // Border radius set to 6
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.redColor, width: 1),
            borderRadius: BorderRadius.circular(6), // Border radius set to 6
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey, width: 0.7),
            borderRadius: BorderRadius.circular(6), // Border radius set to 6
          ),
          errorText: widget.errorText,
        ),
      ),
    );
  }
}
