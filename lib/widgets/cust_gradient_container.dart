import 'package:flutter/material.dart';
import '../utils/size_config.dart';

class CustGradientContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;

  const CustGradientContainer({
    Key? key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(32),
        gradient: LinearGradient(
          begin: Alignment(-0.5, -0.5), // Adjusted for 335.89 degrees
          end: Alignment(0.5, 0.5),     // Adjusted for 335.89 degrees
          stops: [-0.4767, 0.663],      // Convert percentages to decimal
          colors: [
            Color.fromRGBO(255, 255, 255, 0.4), // rgba(255, 255, 255, 0.4)
            Color.fromRGBO(110, 176, 254, 0.8), // rgba(110, 176, 254, 0.8)
          ],
        ),
      ),
      child: child,
    );
  }
} 