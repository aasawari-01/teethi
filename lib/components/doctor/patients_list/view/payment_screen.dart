import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:teethi/components/doctor/patients_list/view/patient_history_screen.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/widgets/cust_border.dart';
import 'package:teethi/widgets/cust_textfield.dart';
import '../../../../../widgets/cust_text.dart';
import '../../../../../widgets/cust_button.dart';
import '../../../../../constants/colors.dart';
import '../../../../../utils/size_config.dart';
import '../../../../../widgets/custom_app_bar.dart';
import '../../../../constants/app_images.dart';

class PaymentScreen extends StatelessWidget {
  final TextEditingController instructionsController=TextEditingController();
   PaymentScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: "Payment",
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 85,
              height: 85,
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
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            CustText(
              name: 'Amir Shaikh',
              size: 1.8,
              fontWeightName: FontWeight.w500,
            ),
            SizedBox(height: 3 * SizeConfig.heightMultiplier),
            CustBorder(
              horizontalPadding:6,
              verticalPadding: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow('Gender', 'Male'),
                  _buildDetailRow('Age', '44'),
                  _buildDetailRow('Gender', 'Male'),
                  _buildDetailRow('DOB', '10/5/1980'),
                  _buildDetailRow('Blood Group', 'A+'),
                  _buildDetailRow('Treatment', 'Teeth Cleaning'),
                  _buildDetailRow('Date & Timing', '8 December, 2023 | 11.00AM'),
                  SizedBox(height: 3 * SizeConfig.heightMultiplier),
                  Align(
                      alignment: Alignment.centerLeft,
                      child:  CustText(name: "Instructions", size: 1.4, fontWeightName: FontWeight.w500, color: AppColors.textColor)
                  ),
                  SizedBox(height: 1 * SizeConfig.heightMultiplier),
                  CustomTextField(controller: instructionsController,maxLines: 3,hintText: "Enter the Instructions",),
                ],
              ),
            ),
           SizedBox(height: 4 * SizeConfig.heightMultiplier),
            CustButton(
              name: 'Mark the treatment completed',
              size: double.infinity,
              onSelected: (_) {
                  Get.to(() => PatientHistoryScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.8 * SizeConfig.heightMultiplier),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // Align items to the start vertically
        children: [
          Expanded(
            flex: 3, // Allocate 2 parts of space to the label
            child: CustText(name: label, size: 1.4, fontWeightName: FontWeight.w500, color: AppColors.textColor),
          ),
          Expanded(
            flex: 4, // Allocate 3 parts of space to the value
            child: CustText(
              name: value,
               size: 1.4,
                fontWeightName: FontWeight.w500,
                color: AppColors.textColorLight2
            ),
          ),
        ],
      ),
    );
  }
}

 