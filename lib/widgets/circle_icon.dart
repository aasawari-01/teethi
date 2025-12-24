import 'package:flutter/material.dart';

import '../constants/colors.dart';

class CircleIcon extends StatelessWidget {
  final IconData icon;

  const CircleIcon({required this.icon,});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x40C7C7C7), // #C7C7C740
            blurRadius: 25,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Center(
        child: Icon(icon, color: AppColors.bgColor),
      ),
    );
  }
}