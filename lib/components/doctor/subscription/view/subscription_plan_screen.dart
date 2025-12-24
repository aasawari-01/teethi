import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teethi/components/doctor/dashboard/view/doctor_dashboard_screen.dart';
import 'package:teethi/constants/colors.dart';
import 'package:teethi/utils/size_config.dart';
import 'package:teethi/widgets/cust_button.dart';
import 'package:teethi/widgets/cust_text.dart';

import '../../../../widgets/cust_border.dart';
import '../controller/subscription_controller.dart';

class SubscriptionPlanScreen extends StatelessWidget {
  final SubscriptionPlanController controller = Get.put(SubscriptionPlanController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: CustText(
          name: 'Subscription Plan',
          size: 2.0,
          fontWeightName: FontWeight.w600,
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textColor,
      ),
      body: Column(
        children: [
          SizedBox(height: 2 * SizeConfig.heightMultiplier),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () => controller.selectPlan(true),
                child: Obx(
                      () => CustText(
                    name: 'Basic',
                    size: 2.2,
                    fontWeightName:  FontWeight.w600,
                    color: controller.isBasicSelected.value ? AppColors.blue2 : AppColors.blue,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => controller.selectPlan(false),
                child: Obx(
                      () => CustText(
                    name: 'Pro',
                    size: 2.2,
                    fontWeightName: FontWeight.w600,
                    color: controller.isBasicSelected.value ? AppColors.blue : AppColors.blue2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4 * SizeConfig.heightMultiplier),
          Obx(
                () => AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              child: controller.isBasicSelected.value
                  ? _buildPlanCard('Basic', '1000', 'AED', [
                'Lorem Ipsum is simply dummy text.',
                'Lorem Ipsum is simply dummy text.',
                'Lorem Ipsum',
                'Lorem Ipsum is simply dummy text.',
              ])
                  : _buildPlanCard('Pro', '5000', 'AED', [
                'Lorem Ipsum is simply dummy text for Pro.',
                'Lorem Ipsum is simply dummy text for Pro.',
                'Lorem Ipsum Pro',
                'Lorem Ipsum is simply dummy text for Pro.',
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(String title, String price, String currency, List<String> features) {
    return Container(
      width: 90 * SizeConfig.widthMultiplier,
      child: Stack(
        children: [
          Center(
            child: CustBorder(
              verticalMargin: 2,
              child: Container(
                key: ValueKey<String>(title),
                width: 90 * SizeConfig.widthMultiplier,
                padding: EdgeInsets.only(
                  left: 5 * SizeConfig.widthMultiplier,
                  right: 5 * SizeConfig.widthMultiplier,
                  top: 6 * SizeConfig.heightMultiplier,
                  bottom: 14 * SizeConfig.heightMultiplier
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    end: Alignment.topLeft,
                    colors: [AppColors.bgColor, Color(0xFF6EB0FE)],
                    stops: [0.4383, 1.1977],
                    transform: GradientRotation(342.67 * (3.14159 / 155)),
                  ),
                  border: Border.all(
                    width: 2,
                    color: Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFC7C7C7).withOpacity(0.25),
                      blurRadius: 25.0,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustText(name: title, size: 1.8, fontWeightName: FontWeight.w600, color: AppColors.textColor),
                    SizedBox(height: 3 * SizeConfig.heightMultiplier),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustText(name: price, size: 5.0, fontWeightName: FontWeight.w500, color: AppColors.textColor),
                        SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: CustText(name: currency, size: 2.5, fontWeightName: FontWeight.w500, color: AppColors.blue1),
                        ),
                      ],
                    ),
                    SizedBox(height: 7 * SizeConfig.heightMultiplier),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: features.map((feature) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.check_circle_outline, color: AppColors.primary, size: 18),
                            SizedBox(width: 8),
                            Expanded(
                              child: CustText(name: feature, size: 1.5, color: AppColors.hintTextColor2, fontWeightName: FontWeight.w400,),
                            ),
                          ],
                        ),
                      )).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 50,
            right: 50,
            bottom: 0,
            child: CustButton(
              name: 'Get Started',
              size: 50,
              onSelected: (bool) { Get.to(()=>DoctorDashboardScreen());}
            ),
          ),
        ],
      ),
    );
  }
}