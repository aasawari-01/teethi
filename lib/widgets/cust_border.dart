import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';

import '../constants/colors.dart';
import '../utils/size_config.dart'; // Make sure this is imported


class CustBorder extends StatelessWidget {
  final Widget child;
  final verticalPadding;
  final horizontalPadding;
  final verticalMargin;
  final horizontalMargin;
  final Color? color;
  final double? borderRadius;
  const CustBorder({super.key,required this.child,  this.horizontalPadding=0,this.verticalPadding=0,this.horizontalMargin=0,this.verticalMargin=0, this.color,this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalMargin!=0?horizontalMargin! *SizeConfig.widthMultiplier:0.0, vertical:verticalMargin!=0? verticalMargin*SizeConfig.heightMultiplier:0.0),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding!=0?horizontalPadding! *SizeConfig.widthMultiplier:0.0, vertical:verticalPadding!=0? verticalPadding*SizeConfig.heightMultiplier:0.0),
      decoration: BoxDecoration(
        color: color??AppColors.bgColor,
        border: GradientBoxBorder(
          gradient: LinearGradient(
            colors: [
              Color(0xCCFFFFFF), // rgba(255, 255, 255, 0.8)
              Color(0x66C1E3FD), // rgba(193, 227, 253, 0.4)
            ],
            begin: Alignment.bottomCenter, // Corresponds to 343.96deg
            end: Alignment.topCenter,
          ),
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x40C7C7C7), // #C7C7C740
            blurRadius: 25.0,
            offset: Offset(0, 0),
          ),
        ],
        borderRadius:borderRadius != null?BorderRadius.circular(borderRadius!) : BorderRadius.circular(32),
      ),
      child: child, // Place the provided child inside
    );
  }
}


