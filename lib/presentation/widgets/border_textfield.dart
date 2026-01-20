import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BorderTextField extends StatefulWidget {
  final TextAlignVertical? textAlignVertical;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final Color? cursorColor;
  final IconData? prefix;
  final IconButton? suffixIcon;
  final String? hintText;
  final Widget? labelText;
  bool? isObscure; // Corrected to be a proper boolean
  bool? focus; // This property is included
  bool? enabled;
  bool? readOnly;
  final TextInputType? textInputType;
  final List<TextInputFormatter>? inputFormatter;
  final FormFieldValidator<String>? validator;
  void Function(String)? onChanged;
  String? errorText;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? disabledBorder;
  final int? maxLength;
  final VoidCallback? onTap;
  final TextStyle? textStyle;

  BorderTextField({
    super.key,
    this.textAlignVertical,
    this.contentPadding,
    this.controller,
    this.cursorColor,
    this.prefix,
    this.suffixIcon,
    this.hintText,
    this.onChanged,
    this.errorText,
    this.labelText,
    this.textInputType,
    this.inputFormatter,
    this.validator,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.disabledBorder,
    this.maxLength,
    this.onTap,
    this.textStyle,
    this.isObscure = false, // Default value
    this.focus = false, // Default value
    this.enabled = true, // Default value
    this.readOnly = false, // Default value
  });

  @override
  State<BorderTextField> createState() => _BorderTextFieldState();
}

class _BorderTextFieldState extends State<BorderTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        cursorColor: widget.cursorColor ?? Colors.black, // Default cursor color
        style: widget.textStyle ?? TextStyle(fontFamily: "Quicksand"),
        onTap: widget.onTap ?? () {},
        readOnly: widget.readOnly ?? false,
        autofocus: widget.focus ?? false,
        maxLength: widget.maxLength,
        inputFormatters: widget.inputFormatter,
        keyboardType: widget.textInputType,
        enabled: widget.enabled,
        controller: widget.controller,
        obscureText: widget.isObscure ?? false,
        validator: widget.validator,
        onChanged: widget.onChanged,
        textAlignVertical: widget.textAlignVertical,
        decoration: InputDecoration(
          prefixIcon: widget.prefix != null ? Icon(widget.prefix) : null,
          suffixIcon: widget.suffixIcon,
          hintText: widget.hintText,
         
          hintStyle: const TextStyle(color: Colors.grey),
          contentPadding: widget.contentPadding ??
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0), // Circular border
            borderSide: BorderSide(
              color: Colors.grey,
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0), // Circular border
            borderSide: BorderSide(
              color: Colors.grey,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0), // Circular border
            borderSide: BorderSide(
              color: widget.cursorColor ?? Colors.blue,
              width: 2,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0), // Circular border
            borderSide: BorderSide(
              color: Colors.grey.withOpacity(0.5),
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0), // Circular border
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0), // Circular border
            borderSide: BorderSide(
              color: Colors.red,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
