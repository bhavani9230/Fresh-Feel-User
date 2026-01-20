import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_colors.dart';

// ignore: must_be_immutable
class LabelTextfield extends StatefulWidget {
  final TextAlignVertical? textalignVertical;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final Color? cursorColor;
  final IconData? prefix;
  final IconButton? suffixIcon;
  final String? hintText;
  final String? labelText;
  bool? isObsecre;
  bool? focus;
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
  final int? maxlength;
  final VoidCallback? onTap;
  final TextStyle? textStyle;
  final String obscureCharacter; // New property for custom obscure character

  LabelTextfield({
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
    this.errorText,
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
    this.obscureCharacter = '*', // Default character for obscured text
  });

  @override
  State<LabelTextfield> createState() => _LabelTextfieldState();
}

class _LabelTextfieldState extends State<LabelTextfield> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: TextFormField(
        cursorColor: AppColors.secondaryBlack,
        style: widget.textStyle ?? TextStyle(fontFamily: "Quicksand"),
        onTap: widget.onTap ?? () {},
        readOnly: widget.readOnly ?? false,
        autofocus: widget.focus!,
        maxLength: widget.maxlength,
        inputFormatters: widget.inputFormatter,
        keyboardType: widget.textInputType,
        enabled: widget.enabled,
        controller: widget.controller,
        obscureText: widget.isObsecre!,
        obscuringCharacter: widget.obscureCharacter, // Use custom obscure character
        validator: widget.validator,
        onChanged: widget.onChanged,
        textAlignVertical: widget.textalignVertical,
        decoration: InputDecoration(
          suffixIcon: widget.suffixIcon,
          hintText: widget.hintText,
          labelText: widget.labelText,
          hintStyle: TextStyle(color: AppColors.primaryBlack),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 1),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 1),
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}