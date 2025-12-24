import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:remixicon/remixicon.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/widgets/cust_border.dart';
import '../../../../../widgets/cust_text.dart';
import '../../../../../widgets/cust_button.dart';
import '../../../../../constants/colors.dart';
import '../../../../../utils/size_config.dart';
import '../../../../../widgets/custom_app_bar.dart';
import '../../../../constants/app_images.dart';

class PatientHistoryScreen extends StatelessWidget {
  const PatientHistoryScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure SizeConfig is initialized at the root of your application
    // Removed SizeConfig().init(context) as it should be initialized elsewhere.

    return BaseScreen(
     title: 'Patient History',
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 5* SizeConfig.widthMultiplier, vertical: 2 * SizeConfig.heightMultiplier ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustBorder(
              horizontalPadding: 6,
              verticalPadding: 3,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start, // Align most elements to the start
                children: [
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
                            image: AssetImage(AppAssets.profile),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width:  4 * SizeConfig.widthMultiplier),
                      Column(
                        children: [
                          CustText(name: "Amir Shaikh", size: 1.8, fontWeightName: FontWeight.w600, color: AppColors.textColor),
                          CustText(name: "+97 858 858 8585", size: 1.2, fontWeightName: FontWeight.w400, color: AppColors.textColorLight4),
                        ],
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          // TODO: Implement link action
                        },
                        child: Icon(RemixIcons.attachment_2, color: AppColors.hintTextColor, size: 15),
                      ),
                      SizedBox(width: 3 * SizeConfig.widthMultiplier),
                      // Eye Icon
                      GestureDetector(
                        onTap: () {
                          // TODO: Implement view action
                        },
                        child: Icon(RemixIcons.map_pin_5_line, color: AppColors.hintTextColor, size: 15),
                      ),
                      SizedBox(width: 3 * SizeConfig.widthMultiplier),
                      // Trash Icon
                      GestureDetector(
                        onTap: () {
                          // TODO: Implement delete action
                        },
                        child: Icon(RemixIcons.delete_bin_line, color: AppColors.hintTextColor, size: 15),
                      ),
                    ],
                  ),
                  SizedBox(height: 3 * SizeConfig.heightMultiplier), // Spacing below name

                  // Details Section
                  _buildDetailRow('Gender', 'Male'), // Dummy Data
                  _buildDetailRow('Age', '44'), // Dummy Data
                  _buildDetailRow('DOB', '10/5/1980'), // Dummy Data
                  _buildDetailRow('Blood Group', 'A+'), // Dummy Data
                  _buildDetailRow('Address', 'Gate 1,next to Zayed Port, Al Mina Street. Zayed Port P.O. Box. 54477, Abu Dhabi'), // Dummy Data
                ],
              ),
            ),
            SizedBox(height: 3 * SizeConfig.heightMultiplier), // Using SizeConfig

            // Patient History Section Title
            CustText(
              name: 'Patient History', // Title
              size: 2.0, // Example size
              fontWeightName: FontWeight.bold,
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier), // Using SizeConfig

            // Patient History Entries (Placeholder)
            SizedBox(
              height: 300,
              child: ListView.builder(
                // shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(), // Disable ListView scrolling
                itemCount: 3, // TODO: Use actual history list length
                itemBuilder: (context, index) {
                  return _buildHistoryEntry(index, 3); // Pass index and itemCount
                },
              ),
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

  Widget _buildHistoryEntry(int index, int totalItems) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 20,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 100,
                width: 5,
                decoration: BoxDecoration(
                    color: AppColors.textFieldColor,
                    borderRadius: BorderRadius.circular(5)),
              ),
              Center(
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.blue,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 2 * SizeConfig.widthMultiplier),
        Expanded(
          child: SizedBox(
            height: 100,
            child: CustBorder(
              horizontalMargin: 1,
              verticalMargin: 1,
              horizontalPadding: 4,
              verticalPadding: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustText(
                    name: 'Teeth Cleaning',
                    size: 1.6,
                    fontWeightName: FontWeight.w600,
                  ),
                  SizedBox(height: 1 * SizeConfig.heightMultiplier),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustButton(
                        name: 'Call History',
                        size: 30,
                        sHeight: 30,
                        onSelected: (_) {},
                      ),
                      CustText(
                        name: '20 Jan 2024 8:23 PM',
                        size: 1.4,
                        color: AppColors.hintTextColor2,
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
} 