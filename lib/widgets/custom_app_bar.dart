import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:teethi/constants/colors.dart';
import 'package:teethi/utils/size_config.dart';

import '../constants/app_images.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onLeadingPressed;
  final AdvancedDrawerController? drawerController;
  final List<Widget>? actions;
  final bool showDrawer;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.onLeadingPressed,
    this.drawerController,
    this.actions,
    this.showDrawer = false,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
         showDrawer==true?
          GestureDetector(
            onTap: () {
              if (drawerController != null) {
                drawerController!.showDrawer();
              }
            },
            child: Container(
              padding: EdgeInsets.all(3 * SizeConfig.widthMultiplier),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.bgColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Image.asset(AppAssets.menu, color: AppColors.blue, height: 20, width: 20),
            ),
          ):
         GestureDetector(
           onTap: onLeadingPressed ?? () => Navigator.of(context).pop(),
           child: Container(
             padding: EdgeInsets.all(8.0),
             decoration: BoxDecoration(
               shape: BoxShape.circle,
               color: AppColors.bgColor,
               boxShadow: [
                 BoxShadow(
                   color: Colors.grey.withOpacity(0.2),
                   spreadRadius: 1,
                   blurRadius: 5,
                   offset: Offset(0, 3),
                 ),
               ],
             ),
             child: Icon(TablerIcons.arrow_left, color: AppColors.blue, size: 24),
           ),
         ),

          // Title
          Expanded(
            child: Center(
              child: Text(
                title,
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 2.0 * SizeConfig.textMultiplier,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // Right Icons (Actions)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: actions ?? [],
          ),
        ],
      ),
    );
  }
} 