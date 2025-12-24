import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:teethi/components/doctor/subscription/view/subscription_plan_screen.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/constants/app_images.dart';
import 'package:teethi/widgets/cust_border.dart';
import '../../../../widgets/cust_text.dart';
import '../../../../widgets/cust_button.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/custom_app_bar.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure SizeConfig is initialized at the root of your application
    // Removed SizeConfig().init(context) as it should be initialized elsewhere.

    // Example service list (replace with actual data)
    final List<String> services = [
      'Oral Surgery',
      'Endodontics',
      'Oral Pathology',
      'Orthodontics',
      'Oral Radiology',
      'Periodontics',
    ];

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: CustText(
          name: 'Services',
          size: 2.0,
          fontWeightName: FontWeight.w600,
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier,), // Using SizeConfig
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center, // Use Stack's alignment for centering children
                children: [
                  Image.asset(
                    AppAssets.service_bg,
                    height: 90 * SizeConfig.imageSizeMultiplier,
                    // You might want to adjust fit based on your image and desired behavior
                    // fit: BoxFit.contain,
                  ),
                  // Foreground Image (centered within the Stack)
                  Image.asset(
                    AppAssets.service,
                    height: 40 * SizeConfig.imageSizeMultiplier,
                  ),
                ],
              ),
              SizedBox(height: 1 * SizeConfig.heightMultiplier), // Using SizeConfig
              CustText(
                name: 'Select The Type Of\nService\nYou Want?', // Using\n for line break as in image
                size: 2.6, // Example size
                fontWeightName: FontWeight.w600,
                textAlign: TextAlign.center,
                color: AppColors.textColor5,
              ),
              SizedBox(height: 2 * SizeConfig.heightMultiplier), // Using SizeConfig
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(), // Disable GridView scrolling
                itemCount: services.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 4 * SizeConfig.widthMultiplier, // Using SizeConfig
                  mainAxisSpacing: 2 * SizeConfig.heightMultiplier, // Using SizeConfig
                  mainAxisExtent: 6* SizeConfig.heightMultiplier, // Adjust as needed for button shape
                ),
                itemBuilder: (context, index) {
                  return _buildServiceButton(services[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceButton(String serviceName) {
    return CustBorder(child: CustButton(name: serviceName,borderRadius: 50, fontSize:1.6,fontweight:FontWeight.w400,textColor:AppColors.textColor2,color1:AppColors.bgColor, color2:AppColors.bgColor,size: 25, onSelected: (p0) => Get.to(()=>SubscriptionPlanScreen()),));
  }
} 