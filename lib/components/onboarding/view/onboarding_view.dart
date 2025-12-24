import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/gradient_borders.dart';
import '../../../utils/size_config.dart';
import '../../../constants/colors.dart';
import '../../../widgets/cust_border.dart';
import '../../../widgets/cust_button.dart';
import '../../../widgets/cust_text.dart';
import '../../../widgets/dot_indicator.dart';
import '../../auth/view/login_view.dart';
import '../controller/onboarding_controller.dart';

class OnboardingView extends StatelessWidget {
  OnboardingView({super.key});

  final OnboardingController onboardingController = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          body: SafeArea(
            child: GetBuilder<OnboardingController>(
              init: OnboardingController(),
              builder: (controller) => Column(
                key: const Key('onboarding_column'),
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(height: 7 * SizeConfig.heightMultiplier),
                  Container(
                    height: 78 * SizeConfig.heightMultiplier,
                    child: PageView.builder(
                      itemCount: onboardingController.slides.length,
                      onPageChanged: (index) {
                        onboardingController.updateIndex(index);
                      },
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.all(5 * SizeConfig.widthMultiplier),
                          child: CustBorder(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(onboardingController.slides[index]['image']),
                                SizedBox(height: 5 * SizeConfig.heightMultiplier),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10 * SizeConfig.widthMultiplier,
                                  ),
                                  child: CustText(
                                    name: onboardingController.slides[index]['text'],
                                    size: 3.0,
                                    color: AppColors.textColor,
                                    fontWeightName: FontWeight.w600,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(height: 3 * SizeConfig.heightMultiplier),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10 * SizeConfig.widthMultiplier,
                                  ),
                                  child: CustText(
                                    name: onboardingController.slides[index]['desc'],
                                    size: 1.2,
                                    color: AppColors.textColorLight,
                                    fontWeightName: FontWeight.w400,
                                    textAlign: TextAlign.justify,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  onboardingController.currentIndex != 4
                      ? Expanded(
                          child: DotIndicator(
                            count: onboardingController.slides.length - 1,
                            currentIndex: onboardingController.currentIndex,
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.only(
                            bottom: 3.0 * SizeConfig.heightMultiplier,
                            right: 5 * SizeConfig.widthMultiplier,
                            left: 5 * SizeConfig.widthMultiplier,
                          ),
                          child: CustButton(
                            name: "Get Started",
                            size: double.infinity,
                            onSelected: (_) {
                              Get.to(() => LoginView());
                            },
                          ),
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
