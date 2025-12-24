import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'dart:ui';
import '../constants/colors.dart';
import '../utils/size_config.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool readOnly;
  final int? maxLength;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool enabled;
  final int? maxLines;
  final TextCapitalization textCapitalization;

  const CustomTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.labelText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.onChanged,
    this.onSubmitted,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly = false,
    this.maxLength,
    this.maxLines,
    this.validator,
    this.focusNode,
    this.autofocus = false,
    this.enabled = true,
    this.textCapitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5.5 * SizeConfig.heightMultiplier,
      decoration: BoxDecoration(
        color: AppColors.bgColor,
        borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
        border: GradientBoxBorder(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppColors.gradient1,
              AppColors.gradient2,
            ],
            stops: [0.0755, 1.0424],
            transform: GradientRotation(271.06 * (3.14159 / 160)),
          ),
          width:  1,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x33ADADAD),
            blurRadius: 25.0,
            spreadRadius: 0,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: TextFormField(
        enabled: enabled,
        style: GoogleFonts.notoSans(
          color: AppColors.textColor,
          fontWeight: FontWeight.w400,
          fontSize: 1.6 * SizeConfig.textMultiplier,
        ),
        cursorColor: AppColors.textColor,
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        readOnly: readOnly,
        maxLength: maxLength,
        validator: validator,
        focusNode: focusNode,
        autofocus: autofocus,
        maxLines: maxLines??1,
        textCapitalization: textCapitalization,
        onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.notoSans(
            color: AppColors.hintTextColor,
            fontSize: 1.6 * SizeConfig.textMultiplier,
            fontWeight: FontWeight.w400,
          ),
          fillColor: Colors.white,
          filled: true,
          counterText: "",
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),borderSide: BorderSide.none),
          disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),borderSide: BorderSide.none),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10.0,
            vertical: 10.0,
          ),
        ),
      ),
    );
  }
}