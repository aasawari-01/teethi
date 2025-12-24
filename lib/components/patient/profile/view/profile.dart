import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:teethi/components/drawer/base_screen.dart';

import '../../../../constants/app_images.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/cust_border.dart';
import '../../../../widgets/cust_text.dart';
import 'my_profile.dart';


class Profile extends StatelessWidget {
  const Profile({super.key});

  // Helper widget for the upcoming appointment/treatment cards
  Widget _UpcomingCard({
    required String dayNumber,
    required String month,
    required String title,
    required String time,
  }) {
    return CustBorder(
      verticalPadding: 1.5,
      horizontalPadding: 4,
      child: Row(
        children: [
          Container(
            width: 15 * SizeConfig.widthMultiplier,
            height: 15 * SizeConfig.widthMultiplier,
            decoration: BoxDecoration(
              border: GradientBoxBorder(
                gradient: LinearGradient(
                  colors: [
                    Color(0xCC6EB0FE),
                    Color(0x66C1E3FD),
                  ],
                  begin: Alignment.bottomRight,
                  end: Alignment.topLeft,
                ),
                width: 2.0,
              ),
              shape: BoxShape.circle,
              color: AppColors.bgColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustText(name: dayNumber, size: 1.6, fontWeightName: FontWeight.w600, color: AppColors.blue),
                CustText(name: month, size: 1.2, fontWeightName: FontWeight.w500, color: AppColors.blue),
              ],
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustText(name: title, size: 1.6, fontWeightName: FontWeight.w600, color: AppColors.textColor),
                CustText(name: time, size: 1.4, fontWeightName: FontWeight.w400, color: AppColors.textColorLight),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, String> profileDetails = {
      'Gender': 'Male',
      'Age': '44',
      'DOB': '10/5/1980',
      'Blood Group': 'A+',
      'Email ID': 'amir@gmail.com',
      'Mobile No.': '+971 58 654 7891',
    };
    return SafeArea(
      child: BaseScreen(
        title: 'Profile',
        body: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 2 * SizeConfig.heightMultiplier),
                CustBorder(
                  verticalPadding: 2,
                  horizontalPadding: 4,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 12 * SizeConfig.heightMultiplier,
                        height: 12 * SizeConfig.heightMultiplier,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.bgColor, width: 3),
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
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustText(name: 'Amir Shaikh', size: 1.8, fontWeightName: FontWeight.w600, color: AppColors.textColor),
                            SizedBox(height: 4),
                            CustText(name: 'Male - 44 Years old', size: 1.4, fontWeightName: FontWeight.w400, color: AppColors.textColorLight2),
                            SizedBox(height: 4),
                            CustText(name: '+97 858 858 8585', size: 1.4, fontWeightName: FontWeight.w400, color: AppColors.textColorLight2),
                            SizedBox(height: 4),
                            CustText(name: 'amir@gmail.com', size: 1.4, fontWeightName: FontWeight.w400, color: AppColors.textColorLight2),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(),
                          icon: Icon(TablerIcons.edit, color: AppColors.primary, size: 24),
                          onPressed: () {
                            Get.to(() => MyProfileScreen());
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 2 * SizeConfig.heightMultiplier),

                // Upcoming Appointment Section
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6 * SizeConfig.widthMultiplier),
                    child: CustText(name: 'Upcoming Appointment', size: 1.6, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                  ),
                ),
                SizedBox(height: 1 * SizeConfig.heightMultiplier),
                _UpcomingCard(dayNumber: '06', month: 'Feb', title: 'Today', time: '5.30 PM'),

                SizedBox(height: 2 * SizeConfig.heightMultiplier),

                // Upcoming Treatment Section
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6 * SizeConfig.widthMultiplier),
                    child: CustText(name: 'Upcoming Treatment', size: 1.6, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                  ),
                ),
                SizedBox(height: 1 * SizeConfig.heightMultiplier),
                _UpcomingCard(dayNumber: '06', month: 'Feb', title: 'Dental Implant', time: '5.30 PM'),

                SizedBox(height: 2 * SizeConfig.heightMultiplier),

                // Profile Details Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 6 * SizeConfig.widthMultiplier),
                      child: CustText(name: 'Profile details', size: 1.6, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 6 * SizeConfig.widthMultiplier),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        icon: Icon(TablerIcons.edit, color: AppColors.primary, size: 24),
                        onPressed: () {
                          // Handle edit icon press
                        },
                      ),
                    ),
                  ],
                ),

                CustBorder(
                  verticalPadding: 2,
                  horizontalPadding: 4,
                  child: Column(
                    children: profileDetails.entries.map((entry) {
                      return _DetailRow(label: entry.key, value: entry.value);
                    }).toList(),
                  ),
                ),

                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final VoidCallback? onIconTap;
  const _DetailRow({required this.label, required this.value, this.icon, this.onIconTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(flex:2,child: CustText(name: label, size: 1.4,color: Colors.black,)),
          Expanded(
            flex: 3,
            child: CustText(
              name: value,
              size: 1.4,
              fontWeightName: FontWeight.w400,
              color: AppColors.textColorLight2,
            ),
          ),
          Expanded(flex:1,child:  icon != null?
          GestureDetector(
            onTap: onIconTap,
            child: Icon(icon, color: AppColors.blue, size: 18),
          ):SizedBox())

        ],
      ),
    );
  }
}
