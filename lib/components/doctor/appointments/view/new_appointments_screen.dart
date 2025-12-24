import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:teethi/components/doctor/appointments/controller/new_appointments_controller.dart';
import 'package:teethi/constants/app_images.dart';
import 'package:teethi/constants/colors.dart';
import 'package:teethi/utils/size_config.dart';
import 'package:teethi/widgets/cust_border.dart';
import 'package:teethi/widgets/cust_button.dart';
import 'package:teethi/widgets/cust_text.dart';
import 'package:teethi/widgets/custom_app_bar.dart';

import '../../../../widgets/circle_icon.dart';
import '../../../drawer/base_screen.dart';

class NewAppointmentsScreen extends StatelessWidget {
  final NewAppointmentsController controller = Get.put(NewAppointmentsController());

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: 'New Appointments',
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4 * SizeConfig.widthMultiplier),
        child: Column(
          children: [
            SizedBox(height: 1 * SizeConfig.heightMultiplier),
            Obx(() => CustBorder(
              verticalPadding: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildTabItem(0, 'Confirmed'),
                  _buildTabItem(1, 'Not Confirmed'),
                  _buildTabItem(2, 'Cancelled'),
                  _buildTabItem(3, 'Rescheduled'),
                ],
              ),
            )),
            SizedBox(height: 1 * SizeConfig.heightMultiplier),
            Expanded(
              child: Obx(() {
                switch (controller.selectedTabIndex.value) {
                  case 0:
                    return _buildConfirmedAppointmentsList();
                  case 1:
                    return _buildNotConfirmedAppointmentsList();
                  case 2:
                    return Center(child: CustText(name: 'Cancelled Appointments', size: 1.8)); // Placeholder
                  case 3:
                    return Center(child: CustText(name: 'Rescheduled Appointments', size: 1.8)); // Placeholder
                  default:
                    return Container();
                }
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, String title) {
    final isSelected = controller.selectedTabIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: isSelected?
          CustButton(name: title, size:25,sHeight: 30,fontSize: 1.4, onSelected: (p0) {},):
      Container(
        child: CustText(
          name: title,
          size: 1.4,
          fontWeightName: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppColors.primary : AppColors.textColorLight,
        ),
      )

      // Column(
      //   children: [
      //     CustText(
      //       name: title,
      //       size: 1.6,
      //       fontWeightName: isSelected ? FontWeight.w600 : FontWeight.w400,
      //       color: isSelected ? AppColors.primary : AppColors.textColorLight,
      //     ),
      //     SizedBox(height: 0.5 * SizeConfig.heightMultiplier),
      //   ],
      // ),
    );
  }

  Widget _buildConfirmedAppointmentsList() {
    // TODO: Implement building the list of confirmed appointments
    return ListView.builder(
      itemCount: 5, // Dummy count
      itemBuilder: (context, index) {
        // Using dummy data that mimics the structure needed
        final appointment = {
          'imagePath': AppAssets.profile, // Replace with actual image path
          'name': 'Amir Shaikh', // Dummy name for confirmed
          'details': 'Teeth Cleaning', // Dummy treatment
          'dateTime': '18 December, 2023 | ${11 + index}.00AM', // Dummy date/time
          'hasVideo': index % 2 == 0, // Dummy video icon condition
          'isConfirmed': true, // Indicate this is for the confirmed list
        };
        return _buildAppointmentListItem(appointment, context);
      },
    );
  }

  Widget _buildNotConfirmedAppointmentsList() {
    // TODO: Implement building the list of not confirmed appointments
     return ListView.builder(
      itemCount: 5, // Dummy count
      itemBuilder: (context, index) {
        // Using dummy data that mimics the structure needed
        final appointment = {
          'imagePath': AppAssets.profile, // Replace with actual image path
          'name': index % 2 == 0 ? 'Shahid Khan' : 'Ali Shaikh', // Dummy names for not confirmed
          'details': index % 3 == 0 ? 'Implant' : (index % 3 == 1 ? 'Braces' : 'Teeth Cleaning'), // Dummy treatments
          'dateTime': '18 December, 2023 | ${12 + index}.30PM', // Dummy date/time
          'hasVideo': index % 2 == 0, // Dummy video icon condition
          'isConfirmed': false, // Indicate this is for the not confirmed list
        };
        return _buildAppointmentListItem(appointment, context);
      },
    );
  }

  Widget _buildAppointmentListItem(Map<String, dynamic> appointment, BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (appointment['isConfirmed'] == true) {
          print('Tapped on Confirmed Appointment: ${appointment['name']}');
          _showConfirmedAppointmentDetailsPopup(context, appointment);
        } else {
           print('Tapped on Not Confirmed Appointment: ${appointment['name']}');
          _showNotConfirmedAppointmentDetailsPopup(context, appointment);
        }
      },
      child: CustBorder(
        verticalMargin: 0.8,
        verticalPadding: 1.5,
        horizontalPadding: 4,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center, // Align items vertically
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustText(name: appointment['name'] ?? '', size: 1.7, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                  SizedBox(height: 0.8 * SizeConfig.heightMultiplier),
                  CustText(name: appointment['details'] ?? '', size: 1.3, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                  CustText(name: appointment['dateTime'] ?? '', size: 1.3, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                ],
              ),
            ),
            // Action Icons (Chat/Video)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                    padding: EdgeInsets.only(right: 2 * SizeConfig.widthMultiplier), // Add spacing
                    child:  appointment['hasVideo'] == true?Icon(TablerIcons.video, color: AppColors.primaryDark, size: 24):Icon(TablerIcons.brand_hipchat, color: AppColors.primaryDark, size: 24), // Video icon
                  ), // Chat icon
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmedAppointmentDetailsPopup(BuildContext context, Map<String, dynamic> appointment) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.bgColor,
          contentPadding: EdgeInsets.zero, // Remove default padding
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          content: CustBorder(
            horizontalPadding: 6,
            verticalPadding: 3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start, // Keep start alignment for most elements
              children: [
                // Close button
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    child: Icon(Icons.close, color: AppColors.textColorLight, size: 20), // Adjusted size
                    onTap: () => Get.back(),
                  ),
                ),
                SizedBox(height: 1.5 * SizeConfig.heightMultiplier), // Spacing after close button
                // Patient Image and Name
                Center(
                  child: Container(
                    width: 12*SizeConfig.heightMultiplier,
                    height:12*SizeConfig.heightMultiplier,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.bgColor, width: 2),
                      image: DecorationImage(
                        image: AssetImage(AppAssets.profile),
                        // fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x40000000),
                          blurRadius: 25,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 1.5 * SizeConfig.heightMultiplier), // Spacing below image
                Center(
                  child: CustText(name: appointment['name'] ?? '', size: 1.8, fontWeightName: FontWeight.w600, color: AppColors.textColor), // Keep original size and weight for name
                ),
                SizedBox(height: 4 * SizeConfig.heightMultiplier), // Spacing below name

                // Details Section
                _buildDetailRow('Gender', 'Male'), // Dummy Data
                _buildDetailRow('Age', '44'), // Dummy Data
                _buildDetailRow('DOB', '10/5/1980'), // Dummy Data
                _buildDetailRow('Blood Group', 'A+'), // Dummy Data
                _buildDetailRow('Treatment', appointment['details'] ?? ''),
                _buildDetailRow('Date & Timing', appointment['dateTime'] ?? ''),

                SizedBox(height: 2 * SizeConfig.heightMultiplier), // Spacing below details

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start, // Align items to the start vertically
                  children: [
                    Expanded(
                      flex: 2, // Allocate 2 parts of space to the label
                      child: CustText(name: "Upload Reports", size: 1.4, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          _buildReportRow('Blood Reports', RemixIcons.attachment_2),
                          _buildReportRow('History', RemixIcons.history_line),
                          _buildReportRow('X-Ray', RemixIcons.tooth_line),
                        ],
                      )
                    ),
                  ],
                ),
                SizedBox(height: 2 * SizeConfig.heightMultiplier),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                  CircleIcon(icon: TablerIcons.video,),
                  SizedBox(width: 2 * SizeConfig.widthMultiplier),
                  CircleIcon(icon: RemixIcons.chat_1_line),
                ],)
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.8 * SizeConfig.heightMultiplier),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // Align items to the start vertically
        children: [
          Expanded(flex:2,child: SizedBox(),),
          Expanded(
            flex: 3, // Allocate 2 parts of space to the label
            child: CustText(name: label, size: 1.4, fontWeightName: FontWeight.w500, color: AppColors.textColor),
          ),
          Expanded(
            flex: 4, // Allocate 3 parts of space to the value
            child: Text(
              value,
              style: TextStyle(
                 fontSize: 1.4 * SizeConfig.textMultiplier,
                 fontWeight: FontWeight.w500,
                 color: AppColors.textColorLight2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportRow(String label, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.8 * SizeConfig.heightMultiplier), // Keep vertical padding consistent
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary), // Use AppColors.primary for icon color
          SizedBox(width: 2 * SizeConfig.widthMultiplier),
          CustText(name: label, size: 1.4, fontWeightName: FontWeight.w500, color: AppColors.textColor),
        ],
      ),
    );
  }

  void _showNotConfirmedAppointmentDetailsPopup(BuildContext context, Map<String, dynamic> appointment) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero, // Remove default padding
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32), // Standard AlertDialog border radius
          ),
          content: CustBorder(
            horizontalPadding: 6,
            verticalPadding: 3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start, // Align most elements to the start
              children: [
                 Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    child: Icon(Icons.close, color: AppColors.textColorLight, size: 20), // Adjusted size
                    onTap: () => Get.back(),
                  ),
                ),
                 SizedBox(height: 1.5 * SizeConfig.heightMultiplier), // Spacing after close button
                Row(
                  children: [
                    Container(
                      width: 15 * SizeConfig.widthMultiplier, // Consistent size
                      height: 15 * SizeConfig.widthMultiplier, // Consistent size
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                         border: Border.all(color: AppColors.bgColor, width: 2), // Add white border
                         boxShadow: [
                           BoxShadow(
                             color: Color(0x40000000), // Add box shadow
                             blurRadius: 25,
                             offset: Offset(0, 4),
                           ),
                         ],
                        image: DecorationImage(
                          image: AssetImage(appointment['imagePath'] ?? AppAssets.profile),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width:  4 * SizeConfig.widthMultiplier),
                    CustText(name: appointment['name'] ?? '', size: 1.8, fontWeightName: FontWeight.w600, color: AppColors.textColor),
                  ],
                ),
                SizedBox(height: 3 * SizeConfig.heightMultiplier), // Spacing below name

                // Details Section
                _buildDetailRow('Gender', 'Male'), // Dummy Data
                _buildDetailRow('Age', '44'), // Dummy Data
                _buildDetailRow('DOB', '10/5/1980'), // Dummy Data
                _buildDetailRow('Blood Group', 'A+'), // Dummy Data
                _buildDetailRow('Treatment', appointment['details'] ?? ''),
                _buildDetailRow('Date & Timing', appointment['dateTime'] ?? ''),
                _buildDetailRow('Upload Reports', 'Blood Reports'),
                _buildDetailRow('Upload Reports', 'Blood Reports'),
                SizedBox(height: 4 * SizeConfig.heightMultiplier),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start, // Align items to the start vertically
                  children: [
                    Expanded(flex:1,child: SizedBox(),),
                    Expanded(
                      flex: 3, // Allocate 2 parts of space to the label
                      child: Row( // Wrap checkbox and text in a row within Expanded
                        children: [
                          Checkbox(value: false, onChanged: (bool? value) { /* TODO: Implement logic */ }),
                          Flexible( // Use Flexible to prevent overflow
                            child: CustText(name: 'Normal Case', size: 1.4, color: AppColors.textColor,fontWeightName: FontWeight.w500,),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Row(
                          children: [
                           Checkbox(value: false, onChanged: (bool? value) { /* TODO: Implement logic */ }),
                      Flexible(
                        child: CustText(name: 'Critical Case', size: 1.4, color: AppColors.textColor,fontWeightName: FontWeight.w500,),
                      ),
                   ] ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: CircleIcon(icon: RemixIcons.chat_1_line), // Assuming CircleIcon exists
                ),
                SizedBox(height: 3 * SizeConfig.heightMultiplier),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustBorder(
                      child: CustButton(name: "Cancel", textColor:AppColors.textColorLight,size: 20,sHeight: 25,fontSize: 1.3, color1:AppColors.bgColor, color2:AppColors.bgColor,onSelected: (p0) {
                      },),
                    ),
                   CustButton(name: "Rescedule", size: 20,sHeight: 25,fontSize: 1.3, onSelected: (p0){}),
                    CustButton(name: "Rescedule", size: 20,sHeight: 25,fontSize: 1.3, onSelected: (p0){}),
                  ],
                ),
                 SizedBox(height: 1 * SizeConfig.heightMultiplier),
              ],
            ),
          ),
        );
      },
    );
  }
} 