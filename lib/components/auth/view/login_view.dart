import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teethi/widgets/cust_border.dart';

import '../../../constants/app_images.dart';
import '../../../constants/colors.dart';
import '../../../utils/size_config.dart';
import '../../../widgets/cust_button.dart';
import '../../../widgets/cust_text.dart';
import '../../../widgets/cust_textfield.dart';
import '../../doctor/subscription/view/services_screen.dart';
import '../../doctor/subscription/view/subscription_plan_screen.dart';
import '../../patient/dashboard/view/home.dart';
import '../controller/login_controller.dart';
import 'registration_type_screen.dart';
import 'register_view.dart';

class LoginView extends StatelessWidget {
  var loginController = Get.put(LoginController());

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.snackbar(
          'Exit App',
          'Press back again to exit',
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 2),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        body: GetBuilder<LoginController>(
          init: LoginController(),
          builder: (controller) => Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 10*SizeConfig.heightMultiplier,),
                  CustBorder(
                      horizontalPadding:2 * SizeConfig.widthMultiplier,
                     verticalPadding: 0.7 * SizeConfig.heightMultiplier,
                    horizontalMargin: 5,
                    child: SizedBox(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.logo,
                            height: 4 * SizeConfig.heightMultiplier,
                          ),
                          CustText(
                              name: "Teethi",
                              size: 0.5*SizeConfig.textMultiplier,
                              color: AppColors.textColor,
                              fontWeightName: FontWeight.w600),
                          SizedBox(
                            height:6 *SizeConfig.heightMultiplier,
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustText(
                                name: "Username",
                                size: 1.6,
                                color: AppColors.textColor,
                                fontWeightName: FontWeight.w500),
                          ),
                          SizedBox(height: 1.0 * SizeConfig.heightMultiplier),
                          CustomTextField(controller: controller.userNameController,hintText: "Enter Username",),
                          SizedBox(height: 2.0 * SizeConfig.heightMultiplier),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustText(
                                name: "Password",
                                size: 1.6,
                                color: AppColors.textColor,
                                fontWeightName: FontWeight.w500),
                          ),
                          SizedBox(height: 1 * SizeConfig.heightMultiplier),
                          CustomTextField(controller: controller.passwordController,
                            hintText: "Enter Password",
                            obscureText: controller.obscureText,
                            keyboardType: TextInputType.visiblePassword,
                            textInputAction: TextInputAction.go,),

                          SizedBox(height: 2.2 * SizeConfig.heightMultiplier),
                          GestureDetector(
                            onTap: () {
                              // Get.to(ForgotView());
                            },
                            child:  Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: CustText(
                                  name: "Forgot Password",
                                  size: 1.6,
                                  color: AppColors.textColor,
                                  fontWeightName: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 6*SizeConfig.heightMultiplier,),
                  Padding(
                    padding:EdgeInsets.symmetric(
                    horizontal: 5 * SizeConfig.widthMultiplier,
                    ),
                    child: CustButton(name: "Login", size: double.infinity,onSelected: (bool ) {
                      // Assuming loginController has a login method
                      controller.loginUser();
                    },),
                  ),
                  SizedBox(height: 2*SizeConfig.heightMultiplier,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustText(name: "Don't have an account?", size: 1.6,
                          color: AppColors.textColor,
                          fontWeightName: FontWeight.w500 ),
                      SizedBox(width: 1 * SizeConfig.widthMultiplier,),
                      GestureDetector(
                          onTap: () => Get.to(()=>RegistrationTypeScreen()),
                          child: CustText(name: "Sign up", size: 1.6,
                              color: AppColors.primaryDark,
                              fontWeightName: FontWeight.w500 )),
                    ],
                  ),
                   // Observe loginSuccess for navigation
                   Obx(() {
                     if (controller.loginSuccess.value) {
                       Future.microtask(() {
                         if (!controller.isPatientUser) { // Check if the logged-in user is a Doctor
                           Get.offAll(() => ServicesScreen()); // Navigate Doctor to subscription
                         } else {
                           Get.offAll(() => ProceduresScreen()); // Navigate Patient to home
                         }
                         controller.loginSuccess.value = false; // Reset the flag
                       });
                     }
                     return SizedBox.shrink(); // Return an empty widget
                   }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _fieldFocusChange(
      BuildContext context, FocusNode currentFocus, FocusNode nextFocus) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }
}
