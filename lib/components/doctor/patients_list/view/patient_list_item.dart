import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:teethi/constants/colors.dart';
import 'package:teethi/utils/size_config.dart';
import 'package:teethi/widgets/cust_border.dart';
import 'package:teethi/widgets/cust_text.dart';

import '../controller/patient_list_controller.dart';

class PatientListItem extends StatelessWidget {
  final int index;
  final String name;
  final String imagePath;
  final PatientListController controller;

  const PatientListItem({
    Key? key,
    required this.index,
    required this.name,
    required this.imagePath,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustBorder(
      verticalMargin: 1,
      horizontalMargin: 5,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 3 * SizeConfig.widthMultiplier,
          vertical: 1 * SizeConfig.heightMultiplier,
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.bgColor,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x40000000), // #00000040, 25% opacity black
                    blurRadius: 25,
                    offset: Offset(0, 4),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 4 * SizeConfig.widthMultiplier),
            // Name
            Expanded(
              child: CustText(
                name: name,
                size: 1.7,
                fontWeightName: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),
            // Actions (three dots or icons)
            Obx(() {
              bool isActionsVisible = controller.visibleActionIndex.value == index;
              return isActionsVisible
                  ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Link Icon
                  GestureDetector(
                    onTap: () {
                      // TODO: Implement link action
                      print('Link tapped for $name');
                    },
                    child: Icon(RemixIcons.attachment_2, color: AppColors.hintTextColor, size: 15),
                  ),
                  SizedBox(width: 3 * SizeConfig.widthMultiplier),
                  // Eye Icon
                  GestureDetector(
                    onTap: () {
                      // TODO: Implement view action
                      print('View tapped for $name');
                    },
                    child: Icon(RemixIcons.map_pin_5_line, color: AppColors.hintTextColor, size: 15),
                  ),
                  SizedBox(width: 3 * SizeConfig.widthMultiplier),
                  // Trash Icon
                  GestureDetector(
                    onTap: () {
                      // TODO: Implement delete action
                      print('Delete tapped for $name');
                    },
                    child: Icon(RemixIcons.delete_bin_line, color: AppColors.hintTextColor, size: 15),
                  ),
                ],
              )
                  : GestureDetector(
                onTap: () {
                  controller.toggleActionButtons(index);
                },
                child: Icon(Icons.more_horiz, color: AppColors.textColorLight4, size: 20),
              );
            }),
          ],
        ),
      ),
    );
  }
}