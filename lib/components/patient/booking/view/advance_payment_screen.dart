import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

import '../../../../constants/app_images.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/cust_border.dart';
import '../../../../widgets/cust_button.dart';
import '../../../../widgets/cust_text.dart';
import 'confirmation_screen.dart';

class AdvancePaymentScreen extends StatefulWidget {
  final VoidCallback onNext;

  const AdvancePaymentScreen({Key? key, required this.onNext}) : super(key: key);

  @override
  State<AdvancePaymentScreen> createState() => _AdvancePaymentScreenState();
}

class _AdvancePaymentScreenState extends State<AdvancePaymentScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 2 * SizeConfig.heightMultiplier),
          // Doctor info card
          CustBorder(
            verticalPadding: 2,
            horizontalPadding: 4,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 9*SizeConfig.heightMultiplier,
                  height:9*SizeConfig.heightMultiplier,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.bgColor, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x40000000), // #00000040, 25% opacity black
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
                    padding: EdgeInsets.only(top: 1*SizeConfig.heightMultiplier),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustText(name: 'Dr. Amir Shaikh', size: 1.6, fontWeightName: FontWeight.w500),
                        CustText(name: 'BDS', size: 1.4, color: AppColors.textColorLight4),
                      ],
                    ),
                  ),
                ),
                Column(
                  children: [
                    SizedBox(height: 5 * SizeConfig.heightMultiplier),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier, vertical:1 * SizeConfig.heightMultiplier),
                      decoration: BoxDecoration(
                        color: AppColors.bgColor,
                        border: GradientBoxBorder(
                          gradient: LinearGradient(
                            colors: [
                              Color(0x70BCBCBC),
                              Color(0x4DFFFFFF),
                            ],
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                          ),
                          width: 1.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x33ADADAD), // #ADADAD33
                            blurRadius: 15.0,
                            offset: Offset(0, 0),
                          ),
                        ],
                        // Border radius is handled by ClipRRect and BoxDecoration
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child:Row(
                        children: [
                          Icon(Icons.monetization_on, color: AppColors.blue, size: 18),
                          SizedBox(width: 2),
                          CustText(name: '500', size: 1.4, color: AppColors.textColorLight2, fontWeightName: FontWeight.w600),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 2 * SizeConfig.heightMultiplier),
          CustBorder(
              horizontalPadding: 6,
              verticalPadding: 3,
              child: Column(
                children: [
                  _DetailRow(label: 'Treatment', value: 'Teeth Cleaning',icon: TablerIcons.edit),
                  _DetailRow(label: 'Date & Timing', value: '22 November 2023 | 11.00AM'),
                  SizedBox(height: 1.5 * SizeConfig.heightMultiplier),
                  _DetailRow(label: 'Upload Reports', value: 'Blood Reports', icon: TablerIcons.edit, onIconTap: () {}),
                  SizedBox(height: 5 * SizeConfig.heightMultiplier),
                  // Basic charges
                  CustBorder(
                    verticalPadding: 1 ,horizontalPadding: 3,
                    child: Row(
                      children: [
                        CustText(name: 'Basic Charges', size: 1.4, color: AppColors.textColorLight2),
                        Spacer(),
                        Icon(Icons.monetization_on, color: AppColors.blue, size: 18),
                        SizedBox(width: 2),
                        CustText(name: '500', size: 1.4, color: AppColors.textColorLight2, fontWeightName: FontWeight.w600),
                        Spacer(),
                      ],
                    ),
                  ),
                  SizedBox(height: 2 * SizeConfig.heightMultiplier),
                  Row(
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (bool? value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                        },
                        visualDensity: VisualDensity.compact,
                        side: BorderSide(color: AppColors.blue, width: 2),
                        checkColor: AppColors.bgColor,
                        activeColor: AppColors.blue,
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isChecked = !isChecked;
                            });
                          },
                          child: CustText(
                            name: 'I have read and agree to the terms and Privacy Policy',
                            size: 1.2,
                            color: AppColors.textColorLight2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
          SizedBox(height: 2 * SizeConfig.heightMultiplier),
          CustButton(
            name: 'Make an Advance Payment',
            size: double.infinity,
            onSelected: (_) {
              if (isChecked) {
                Get.to(() => const ConfirmationScreen());
                widget.onNext(); // Navigate to next page
              } else {
                Get.snackbar(
                  'Error',
                  'Please accept the terms and conditions',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
          ),
        ],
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
          Expanded(flex:2,child: CustText(name: label, size: 1.2, color: AppColors.textColorLight2)),

          Expanded(
            flex: 3,
            child: CustText(
              name: value,
              size: 1.2,
              fontWeightName: FontWeight.w600,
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
