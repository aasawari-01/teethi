import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/components/drawer/drawer_screen.dart';
import 'package:teethi/widgets/cust_border.dart';
import 'package:teethi/widgets/cust_button.dart';
import 'package:teethi/widgets/cust_text.dart';

import '../../../../constants/app_images.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../controller/ProceduresController.dart';
import 'doctor_List.dart';

class ProceduresScreen extends StatefulWidget {
  const ProceduresScreen({Key? key}) : super(key: key);

  @override
  State<ProceduresScreen> createState() => _ProceduresScreenState();
}

class _ProceduresScreenState extends State<ProceduresScreen> {
  final ProceduresController controller = Get.find<ProceduresController>();

  @override
  void dispose() {
    // Don't delete the controller since it's permanent
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DrawerScreen(
      child: BaseScreen(
        title: 'Choose Procedures',
        showDrawer: true,
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    final titles = [
      'Consultation', 'Tooth Pain', 'Cleaning', 'Braces', 'Dental Implant'
    ];
    final images = [
        AppAssets.patient_dashboard1,
        AppAssets.patient_dashboard2,
        AppAssets.patient_dashboard3,
        AppAssets.patient_dashboard4,
        AppAssets.patient_dashboard5,
    ];

    return GetBuilder<ProceduresController>(
      init: Get.find<ProceduresController>(),
      builder: (controller) => SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: titles.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 22 * SizeConfig.heightMultiplier,
              ),
              itemBuilder: (context, index) {
                return ProcedureCard(
                  title: titles[index],
                  image: images[index],
                  checked: controller.checkboxValues[index],
                  onChanged: (value) => controller.toggleCheckbox(index),
                );
              },
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            // Bottom input field
            CustBorder(
              horizontalMargin: 5,
              horizontalPadding: 5,
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Enter the details',
                  hintStyle: GoogleFonts.notoSans(
                    color: AppColors.hintTextColor2,
                    fontSize: 1.8 * SizeConfig.textMultiplier,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier),
              child: CustButton(
                name: "Continue",
                size: double.infinity,
                onSelected: (p0) => Get.to(() => const DoctorListScreen()),
              ),
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
          ],
        ),
      ),
    );
  }
}

class ProcedureCard extends StatelessWidget {
  final String title;
  final String image;
  final bool checked;
  final ValueChanged<bool?> onChanged;

  const ProcedureCard({
    required this.title,
    required this.image,
    required this.checked,
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: 30 * SizeConfig.widthMultiplier,
            margin: EdgeInsets.symmetric(
              horizontal: 4 * SizeConfig.widthMultiplier,
              vertical: 1 * SizeConfig.widthMultiplier,
            ),
            padding: EdgeInsets.only(
              top: 4 * SizeConfig.heightMultiplier,
              bottom: 3 * SizeConfig.heightMultiplier,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColorDark,
                  blurStyle: BlurStyle.outer,
                  blurRadius: 25.0,
                  offset: Offset(0, 0),
                ),
                BoxShadow(
                  color: AppColors.shadowColor,
                  blurRadius: 0.0,
                  offset: Offset(0, 0),
                ),
              ],
              border: Border.all(
                  width: 0.2 * SizeConfig.widthMultiplier,
                  color: Colors.white70),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  image,
                  height: 12 * SizeConfig.imageSizeMultiplier,
                ),
                Spacer(),
                CustText(
                  name: title,
                  size: 1.6,
                  fontWeightName: FontWeight.w500,
                ),
              ],
            ),
          ),
        ),
        Checkbox(
          value: checked,
          onChanged: onChanged,
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}