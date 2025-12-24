import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:teethi/components/doctor/dashboard/controller/doctor_dashboard_controller.dart';
import 'package:teethi/constants/app_images.dart';
import 'package:teethi/constants/colors.dart';
import 'package:teethi/utils/size_config.dart';
import 'package:teethi/widgets/cust_border.dart';
import 'package:teethi/widgets/cust_text.dart';
import 'package:teethi/widgets/custom_app_bar.dart';

import '../../../drawer/base_screen.dart';
import '../../../drawer/drawer_screen.dart';
import '../../appointments/view/new_appointments_screen.dart';
import '../../patients_list/view/patient_list_screen.dart';

class DoctorDashboardScreen extends StatelessWidget {
  final DoctorDashboardController controller = Get.put(DoctorDashboardController());

  @override
  Widget build(BuildContext context) {
    return DrawerScreen(
      child: BaseScreen(
        title: "Dashboard",
        showDrawer: true,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 1 * SizeConfig.heightMultiplier),
                Row(
                  children: [
                    Expanded(
                      child: _buildDashboardCard(
                        'Appointments',
                        AppAssets.appointment,
                        () {
                          Get.to(() => NewAppointmentsScreen());
                        },
                      ),
                    ),
                    SizedBox(width: 4 * SizeConfig.widthMultiplier),
                    Expanded(
                      child: _buildDashboardCard(
                        'Patients',
                        AppAssets.patient,
                        () {
                          Get.to(() => PatientListScreen());
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4 * SizeConfig.heightMultiplier),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustText(
                      name: 'Upcoming Treatments',
                      size: 1.6,
                      fontWeightName: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                    Icon(Icons.calendar_month_outlined, color: AppColors.primary, size: 18), // Placeholder icon
                  ],
                ),
                SizedBox(height: 1 * SizeConfig.heightMultiplier),
                // TODO: Implement Upcoming Treatments List
                Column(
                  children: [
                    _buildTreatmentItem('FRI', 8, 'Amir Shaikh', 'Teeth Cleaning', '11.00AM', true), // Sample item with video
                    _buildTreatmentItem('FRI', 8, 'Nazima Shaikh', 'Teeth Cleaning', '11.00AM', false), // Sample item without video
                    _buildTreatmentItem('FRI', 8, 'Ali Khan', 'Teeth Cleaning', '11.00AM', false), // Sample item without video
                    _buildTreatmentItem('FRI', 8, 'Amir Shaikh', 'Teeth Cleaning', '11.00AM', true), // Sample item with video
                  ],
                ),
                SizedBox(height: 3 * SizeConfig.heightMultiplier),
                CustText(
                  name: 'Critical Cases',
                  size: 1.6,
                  fontWeightName: FontWeight.w500,
                  color: AppColors.primary,
                ),
                SizedBox(height: 1 * SizeConfig.heightMultiplier),
                // TODO: Implement Critical Cases List
                Column(
                  children: [
                    _buildCriticalCaseItem(AppAssets.profile2, 'Javed Shaikh', 'Root canal', '22 November, 2023 | 11.00AM'), // Sample item
                    _buildCriticalCaseItem(AppAssets.profile2, 'Shahid Khan', 'Implant', 'Date | Time'), // Sample item
                  ],
                ),
                SizedBox(height: 4 * SizeConfig.heightMultiplier),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard(String title, String image, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CustBorder(
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: 2 * SizeConfig.heightMultiplier,
            horizontal: 4 * SizeConfig.widthMultiplier,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(image,height: 9 * SizeConfig.heightMultiplier,color: AppColors.blue,),
              SizedBox(height: 1 * SizeConfig.heightMultiplier),
              CustText(
                name: title,
                size: 1.8,
                fontWeightName: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTreatmentItem(String day, int date, String name, String treatment, String time, bool hasVideo) {
    return CustBorder(
      verticalMargin: 1,
      child: Padding(
        padding: EdgeInsets.all(3 * SizeConfig.widthMultiplier),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 11 * SizeConfig.widthMultiplier,
              height: 16 * SizeConfig.widthMultiplier,
              decoration: BoxDecoration(
                color: AppColors.blue, // Use a color similar to the image
                borderRadius: BorderRadius.circular(5 * SizeConfig.widthMultiplier),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustText(name: day, size: 1.4, fontWeightName: FontWeight.w600, color: AppColors.bgColor),
                  CustText(name: date.toString(), size: 1.4, fontWeightName: FontWeight.w600, color: AppColors.bgColor),
                ],
              ),
            ),
            SizedBox(width: 4 * SizeConfig.widthMultiplier),
            // Treatment Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustText(name: name, size: 1.7, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                  SizedBox(height: 0.8 * SizeConfig.heightMultiplier),
                  CustText(name: treatment, size: 1.3, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                  CustText(name: time, size: 1.3, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                ],
              ),
            ),
            // Video Icon (if applicable)
            if (hasVideo) Icon(TablerIcons.video, color: AppColors.blue, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildCriticalCaseItem(String imagePath, String name, String details, String dateTime) {
    return CustBorder(
      verticalMargin: 1,
      child: Padding(
        padding: EdgeInsets.all(3 * SizeConfig.widthMultiplier),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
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
                  image: AssetImage(AppAssets.profile),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 4 * SizeConfig.widthMultiplier),
            // Case Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustText(name: name, size: 1.7, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                  SizedBox(height: 0.8 * SizeConfig.heightMultiplier),
                  CustText(name: details, size: 1.3, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                  CustText(name: dateTime, size: 1.3, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                  ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 