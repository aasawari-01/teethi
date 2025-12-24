import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teethi/components/drawer/base_screen.dart';

import '../../../../constants/app_images.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/cust_border.dart';
import '../../../../widgets/cust_button.dart';
import '../../../../widgets/cust_text.dart';
import '../../profile/view/profile.dart';

class ConfirmationScreen extends StatelessWidget {
  final VoidCallback? onClose;

  const ConfirmationScreen({Key? key, this.onClose}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: 'Confirmation',
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 2 * SizeConfig.heightMultiplier),

              // Doctor Info Card
              CustBorder(
                verticalPadding: 2,
                horizontalPadding: 4,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 9 * SizeConfig.heightMultiplier,
                      height: 9 * SizeConfig.heightMultiplier,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bgColor, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x40000000),
                            blurRadius: 15,
                            offset: Offset(0, 4),
                          ),
                        ],
                        image: DecorationImage(
                          image: AssetImage(AppAssets.profile2),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 1 * SizeConfig.heightMultiplier),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustText(name: 'Dr. Amir Shaikh', size: 1.6, fontWeightName: FontWeight.w500),
                            CustText(name: 'BDS', size: 1.4, color: AppColors.textColorLight4),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 2 * SizeConfig.heightMultiplier),

              // Confirmation Message and Dummy Text
              CustBorder(
                verticalPadding: 2,
                horizontalPadding: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 4 * SizeConfig.heightMultiplier),
                    CustText(
                      name: 'Well Done!',
                      size: 2.2,
                      fontWeightName: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                    SizedBox(height: 2 * SizeConfig.heightMultiplier),
                    CustText(
                      name: 'Your appointment Is confirmed.',
                      size: 1.6,
                      fontWeightName: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 2 * SizeConfig.heightMultiplier),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2 * SizeConfig.widthMultiplier),
                      child: CustText(
                        name: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
                        size: 1.2,
                        color: AppColors.textColorLight4,
                        fontWeightName: FontWeight.w400,
                        textAlign: TextAlign.justify,
                      ),
                    ),
                    SizedBox(height: 5 * SizeConfig.heightMultiplier),
                    CustButton(
                      name: 'Close',
                      size: double.infinity,
                      onSelected: (_) {
                        Get.to(() => Profile());
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}