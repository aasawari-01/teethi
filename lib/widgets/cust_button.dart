import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';
import '../utils/size_config.dart';

class CustButton extends StatelessWidget {
  final String name;
  final double size;
  final Color? color1;
  final Color? color2;
  final double? sHeight;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontweight;
  final Color? borderColor;
  final double? borderRadius;
  final Function(bool) onSelected;

  const CustButton({
    super.key,
    required this.name,
    required this.size,
    required this.onSelected,
    this.color1,
    this.color2,
    this.sHeight,
    this.borderRadius,
    this.textColor,
    this.fontSize,
    this.fontweight,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(true),
      child: Container(
        width: size * SizeConfig.widthMultiplier,
        height: sHeight ?? 5.0 * SizeConfig.heightMultiplier,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
              color1 ?? AppColors.primary,
              color1 ?? AppColors.primary,
              color2 ?? AppColors.primaryDark
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: borderColor?.withOpacity(0.5) ?? Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
              offset: const Offset(0, 0),
            ),
          ],
          borderRadius: BorderRadius.circular(
            borderRadius ?? 6 * SizeConfig.imageSizeMultiplier,
          ),
          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: 1.5,
          ),
          shape: BoxShape.rectangle,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: Text(
                  name,
                  style: GoogleFonts.notoSans(
                    textStyle: TextStyle(
                      color: textColor ?? AppColors.bgColor,
                      fontWeight: fontweight ?? FontWeight.w500,
                      fontSize: (fontSize ?? 1.7) * SizeConfig.textMultiplier,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
