import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/widgets/cust_border.dart';
import 'package:teethi/widgets/cust_button.dart';
import 'package:teethi/widgets/cust_text.dart';
import 'dart:ui';


import '../../../../constants/app_images.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/circle_icon.dart';
import '../../booking/view/appointment_flow_page.dart';
import '../controller/doctor_controller.dart';
import '../model/doctor_list_model.dart';

class DoctorListScreen extends StatelessWidget {
  const DoctorListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BaseScreen(
        title: 'Doctor List',
        body: GetBuilder<DoctorListController>(
          init: DoctorListController(),
          builder: (controller) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 4 * SizeConfig.widthMultiplier),
            child: ListView.builder(
              itemCount: controller.doctors.length,
              itemBuilder: (context, index) {
                final doctor = controller.doctors[index];
                return DoctorCard(
                  doctor: doctor,
                  onBookNow: () => Get.to(() => AppointmentFlowPage()),
                  isSelected: index == 0, // Example: highlight the first doctor
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  final VoidCallback onBookNow;
  final bool isSelected;

  const DoctorCard({
    required this.doctor,
    required this.onBookNow,
    this.isSelected = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    onTap: () {
      showDialog(
        context: context,
        builder: (context) => DoctorDetailDialog(doctor: doctor),
      );
    },
      child: CustBorder(
        verticalMargin: 1,
        horizontalPadding: 4,
        verticalPadding: 2,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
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
                  image: AssetImage(AppAssets.profile2),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustText(
                   name: doctor.name,
                    size: 1.6,
                    fontWeightName: FontWeight.w500,
                  ),
                  SizedBox(height: 4),
                  CustText(
                    name: doctor.qualification,
                    size: 1.4,
                    color: AppColors.textColorLight2,
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Icon(Icons.monetization_on, color: Color(0xFF75BFF6), size: 18),
                    SizedBox(width: 2),
                    CustText(
                     name: doctor.consultationFee.toStringAsFixed(0),
                     size: 1.6,
                     color:Color(0xFF3E3E3F),
                     fontWeightName: FontWeight.w500,
                      ),
                  ],
                ),
                SizedBox(height: 2*SizeConfig.heightMultiplier),
                CustButton(name:  'Book Now', size:30 , sHeight:30.0,onSelected: (p0) => onBookNow(),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorDetailDialog extends StatelessWidget {
  final Doctor doctor;
  const DoctorDetailDialog({required this.doctor, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 40),
      child: CustBorder(
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(vertical: 2*SizeConfig.heightMultiplier, horizontal: 5*SizeConfig.widthMultiplier),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 15*SizeConfig.heightMultiplier,
                      height:15*SizeConfig.heightMultiplier,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bgColor, width: 2),
                        image: DecorationImage(
                          image: AssetImage(AppAssets.profile2),
                          fit: BoxFit.cover,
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
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: GestureDetector(
                              child: Icon(Icons.close, color: AppColors.blue),
                              onTap: () => Navigator.of(context).pop(),
                            ),
                          ),
                          SizedBox(height: 3*SizeConfig.heightMultiplier,),
                          CustText(
                            name: doctor.name,
                            size: 2.0,
                            fontWeightName: FontWeight.w500,
                            ),
                          CustText(
                            name:'${doctor.qualification}. ${doctor.specialization}',
                            size: 1.4,
                            color: AppColors.textColorLight2,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3*SizeConfig.heightMultiplier),
                // Availability, Experience, Patients Treated
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _InfoColumn(
                      icon:  Icon(TablerIcons.clock, color: AppColors.green, size: 3 * SizeConfig.heightMultiplier),
                      label: 'Available',
                      value: '10AM to 7PM',
                    ),
                    _InfoColumn(
                      icon: ImageIcon(AssetImage(AppAssets.check), color:AppColors.orange, size: 7* SizeConfig.imageSizeMultiplier),
                      label: '12 Years',
                      value: 'Experience',
                    ),
                    _InfoColumn(
                      icon:Icon(TablerIcons.user_filled, color: AppColors.blue, size: 3 * SizeConfig.heightMultiplier),
                      label: '32 K',
                      value: 'Patients Treated',
                    ),
                  ],
                ),
                SizedBox(height: 3*SizeConfig.heightMultiplier),
                // Contact icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleIcon(icon: TablerIcons.brand_hipchat,),
                    SizedBox(width: 16),
                    CircleIcon(icon: TablerIcons.phone,),
                    SizedBox(width: 16),
                    CircleIcon(icon: TablerIcons.video,),
                  ],
                ),
                SizedBox(height: 3*SizeConfig.heightMultiplier),
                // Reviews
                Align(
                  alignment: Alignment.centerLeft,
                  child: CustText(
                    name:'VERIFIED PATIENTS REVIEWS',
                    fontWeightName: FontWeight.w600,
                    color: AppColors.textColorLight3,
                    size: 1.6,
                  ),
                ),
                SizedBox(height: 2*SizeConfig.heightMultiplier),
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.blue, size: 6 * SizeConfig.widthMultiplier),
                    SizedBox(width: 2 * SizeConfig.widthMultiplier),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustText(name: '4.8', size:2,color: AppColors.textColorLight3,fontWeightName: FontWeight.w700,),
                        SizedBox(width: 2 * SizeConfig.widthMultiplier),
                        CustText(name: 'Overall Rating', size:1.4,color: AppColors.textColorLight3,fontWeightName: FontWeight.w400,),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.thumb_up, color: AppColors.blue, size: 6 * SizeConfig.widthMultiplier),
                    SizedBox(width: 2 * SizeConfig.widthMultiplier),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustText(name: '96%', size:2,color: AppColors.textColorLight3,fontWeightName: FontWeight.w700,),
                        SizedBox(width: 2 * SizeConfig.widthMultiplier),
                        CustText(name: 'Patients Recommended', size:1.4,color: AppColors.textColorLight3,fontWeightName: FontWeight.w400,),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                // Example review card
                CustBorder(
                verticalPadding: 2,
                  horizontalPadding: 4,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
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
                            image: AssetImage(AppAssets.profile2),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CustText(name: 'Amir Patel', size: 1.6,fontWeightName: FontWeight.w500,),
                                Spacer(),
                                Icon(Icons.star, color:AppColors.blue, size: 16),
                                SizedBox(width: 1 *SizeConfig.widthMultiplier),
                                CustText(name: '4.0', size: 1.6,fontWeightName: FontWeight.w400,),
                              ],
                            ),
                            SizedBox(height: 1 *SizeConfig.heightMultiplier),
                            CustText(
                             name: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s,',
                             fontWeightName: FontWeight.w400,
                              size: 1.4,
                              color: AppColors.textColorLight4,
                            ),
                            SizedBox(height: 1 *SizeConfig.heightMultiplier),
                            CustText(name: '10 Feb, 2024', fontWeightName: FontWeight.w400,
                              size: 1.4,
                              color: AppColors.textColorLight4,),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;

  const _InfoColumn({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        icon,
        SizedBox(height: 4),
        CustText(name: label,size: 1.6,fontWeightName: FontWeight.w700,color: AppColors.textColorLight2,),
        CustText(name: value, size: 1.4,fontWeightName: FontWeight.w500,color: AppColors.textColorLight,),
      ],
    );
  }
}

