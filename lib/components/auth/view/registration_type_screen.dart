import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:teethi/widgets/cust_border.dart';
import '../../../constants/app_images.dart';
import '../../../constants/colors.dart';
import '../../../utils/size_config.dart';
import '../../../widgets/cust_text.dart';
import '../controller/register_controller.dart';
import 'register_view.dart';
import '../../../utils/api_client.dart';
import '../../drawer/drawer_screen.dart' as custom_drawer;

class RegistrationTypeScreen extends StatefulWidget {
  @override
  _RegistrationTypeScreenState createState() => _RegistrationTypeScreenState();
}

class _RegistrationTypeScreenState extends State<RegistrationTypeScreen> with SingleTickerProviderStateMixin {
  final RegisterController controller = Get.put(RegisterController(), permanent: true);
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Interval(0.0, 0.5, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Interval(0.0, 0.5, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
                      CustText(
                        name: 'Choose Account Type',
                        size: 2.4,
                        fontWeightName: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                      SizedBox(height: 1 * SizeConfig.heightMultiplier),
                      CustText(
                        name: 'Select the type of account you want to create',
                        size: 1.6,
                        fontWeightName: FontWeight.w400,
                        color: AppColors.textColorLight,
                      ),
                      SizedBox(height: 4 * SizeConfig.heightMultiplier),
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: SlideTransition(
                          position: _slideAnimation,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildTypeButton(
                                'Patient',
                                'I want to book appointments',
                                Icons.person_outline,
                                false,
                              ),
                              _buildTypeButton(
                                'Doctor',
                                'I want to manage my practice',
                                Icons.medical_services_outlined,
                                true,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String title, String subtitle, IconData icon, bool isDoctor) {
    return Obx(() {
      final isSelected = controller.isDoctorSelected.value == isDoctor;

      return AnimatedContainer(
        duration: Duration(milliseconds: 300),
        width: double.infinity,
        padding: EdgeInsets.all(4 * SizeConfig.widthMultiplier),
        decoration: BoxDecoration(
          gradient: isSelected ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.bgColor.withOpacity(0.5),
              Color(0xFFE7E7E7).withOpacity(0.0),
            ],
            stops: [0.0127, 1.0234],
            transform: GradientRotation(348.18 * (3.14159 / 180)),
          ) : null,
          color: isSelected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(2 * SizeConfig.widthMultiplier),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              controller.selectAndSaveUserType(isDoctor);
              Future.delayed(Duration(milliseconds: 500), () {
                Get.to(() => RegisterView());
              });
            },
            borderRadius: BorderRadius.circular(2 * SizeConfig.widthMultiplier),
            child: Padding(
              padding: EdgeInsets.all(2 * SizeConfig.widthMultiplier),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    padding: EdgeInsets.all(1.5 * SizeConfig.widthMultiplier),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(1.5 * SizeConfig.widthMultiplier),
                    ),
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      child: Icon(
                        icon,
                        key: ValueKey<bool>(isSelected),
                        color: isSelected ? AppColors.primary : Colors.grey,
                        size: 4 * SizeConfig.heightMultiplier,
                      ),
                    ),
                  ),
                  SizedBox(width: 3 * SizeConfig.widthMultiplier),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: Duration(milliseconds: 300),
                          style: TextStyle(
                            fontSize: 1.8 * SizeConfig.textMultiplier,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? AppColors.primary : AppColors.textColor,
                          ),
                          child: Text(title),
                        ),
                        SizedBox(height: 0.5 * SizeConfig.heightMultiplier),
                        AnimatedDefaultTextStyle(
                          duration: Duration(milliseconds: 300),
                          style: TextStyle(
                            fontSize: 1.4 * SizeConfig.textMultiplier,
                            fontWeight: FontWeight.w400,
                            color: isSelected ? AppColors.primary.withOpacity(0.7) : AppColors.textColorLight,
                          ),
                          child: Text(subtitle),
                        ),
                      ],
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 300),
                    child: isSelected
                        ? Icon(
                            Icons.check_circle,
                            key: ValueKey<bool>(true),
                            color: AppColors.primary,
                            size: 2 * SizeConfig.heightMultiplier,
                          )
                        : SizedBox(key: ValueKey<bool>(false)),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
} 