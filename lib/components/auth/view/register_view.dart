import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:remixicon/remixicon.dart';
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
import '../controller/register_controller.dart';
import 'package:teethi/components/doctor/dashboard/view/doctor_dashboard_screen.dart';

class RegisterView extends StatelessWidget {
  var registerController = Get.find<RegisterController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: AppColors.bgColor,
            body: GetBuilder<RegisterController>(
              init: Get.find<RegisterController>(),
              builder: (controller) =>
                  Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                AppAssets.logo,
                                height: 4 * SizeConfig.heightMultiplier,
                              ),
                              CustText(
                                  name: "Teethi",
                                  size: 0.5 * SizeConfig.textMultiplier,
                                  color: AppColors.textColor,
                                  fontWeightName: FontWeight.w600),
                              SizedBox(
                                height: 3 * SizeConfig.heightMultiplier,
                              ),
                              SizedBox(
                                height :60 * SizeConfig.heightMultiplier,
                                  child: CustBorder(
                                    horizontalMargin: 5,
                                  child: SingleChildScrollView(
                                    padding: EdgeInsets.symmetric(horizontal: 4 * SizeConfig.widthMultiplier,vertical: 2 * SizeConfig.heightMultiplier),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _buildLabel("First Name"),
                                        SizedBox(height: 1.0 *
                                            SizeConfig.heightMultiplier),
                                        CustomTextField(
                                          keyboardType: TextInputType.name,
                                          controller: controller.firstController,
                                          hintText: "Enter First Name",
                                          textCapitalization: TextCapitalization.words,
                                        ),
                                        SizedBox(height: 2.0 *
                                            SizeConfig.heightMultiplier),
                                        _buildLabel("Last Name"),
                                        CustomTextField(
                                          controller: controller.lastController,
                                          hintText: "Enter Last Name",
                                          keyboardType: TextInputType.name,
                                          textCapitalization: TextCapitalization.words,
                                        ),
                                        SizedBox(height: 2 *
                                            SizeConfig.heightMultiplier),
                                        _buildLabel("Mobile No."),
                                        CustomTextField(
                                          controller: controller.mobileController,
                                          hintText: "Enter Mobile No.",
                                          keyboardType: TextInputType.phone,
                                          maxLength: 10,
                                        ),
                                        SizedBox(height: 2 *
                                            SizeConfig.heightMultiplier),
                                        _buildLabel("Email ID"),
                                        CustomTextField(
                                          controller: controller.emailController,
                                          hintText: "Enter Email ID",
                                          keyboardType: TextInputType.emailAddress,
                                          textCapitalization: TextCapitalization.none,
                                        ),
                                        SizedBox(height: 2 *
                                            SizeConfig.heightMultiplier),

                                        Obx(() =>
                                            Column(
                                                crossAxisAlignment: CrossAxisAlignment
                                                    .start,
                                                children: [
                                                  if (controller.isDoctorSelected
                                                      .value ==
                                                      true) // Show Doctor specific fields
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment
                                                          .start,
                                                      children: [
                                                        _buildLabel(
                                                            "Health Authority Registration No."),
                                                        CustomTextField(
                                                          controller: controller
                                                              .healthAuthorityController,
                                                          hintText: "Enter the Number",
                                                          keyboardType: TextInputType.number,
                                                          maxLength: 10,
                                                        ),
                                                        SizedBox(height: 2 *
                                                            SizeConfig
                                                                .heightMultiplier),
                                                        _buildLabel(
                                                            "Select Specialization"),
                                                        CustomTextField(
                                                          controller: controller
                                                              .specializationController,
                                                          hintText: "Select the Specialization",
                                                          textCapitalization: TextCapitalization.words,
                                                        ),
                                                      ],
                                                    )
                                                  else
                                                    if (controller
                                                        .isDoctorSelected.value ==
                                                        false) // Show Patient specific fields
                                                      Column(
                                                                  crossAxisAlignment: CrossAxisAlignment
                                                                      .start,
                                                                  children: [
                                                                    _buildLabel(
                                                                        "Age"),
                                                                    CustomTextField(
                                                                      controller: controller
                                                                          .ageController,
                                                                      hintText: "Enter Age",
                                                            keyboardType: TextInputType.number,
                                                            maxLength: 2,
                                                          ),
                                                          SizedBox(height: 2 *
                                                              SizeConfig
                                                                  .heightMultiplier),
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment
                                                                      .start,
                                                                  children: [
                                                                    _buildLabel(
                                                                        "Gender"),
                                                                    Container(
                                                                      height: 5.5 * SizeConfig.heightMultiplier,
                                                                      decoration: BoxDecoration(
                                                                        color: AppColors.bgColor,
                                                                        borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                        border: GradientBoxBorder(
                                                                          gradient: LinearGradient(
                                                                            begin: Alignment.centerLeft,
                                                                            end: Alignment.centerRight,
                                                                            colors: [
                                                                              AppColors.gradient1,
                                                                              AppColors.gradient2
                                                                            ],
                                                                            stops: [0.0755, 1.0424],
                                                                            transform: GradientRotation(271.06 * (3.14159 / 160)),
                                                                          ),
                                                                          width:  1,
                                                                        ),
                                                                        boxShadow: [
                                                                          BoxShadow(
                                                                            color: AppColors.shadowColor2,
                                                                            blurRadius: 25.0,
                                                                            spreadRadius: 0,
                                                                            offset: Offset(0, 7),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      child: DropdownSearch<String>(
                                                                        items: ['Male', 'Female', 'Other'],
                                                                        popupProps: PopupProps.menu(
                                                                          showSearchBox: false,
                                                                          fit: FlexFit.loose,
                                                                          menuProps: MenuProps(
                                                                            backgroundColor: AppColors.bgColor,
                                                                            elevation: 5,
                                                                            shape: RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(10),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        onChanged: (String? newValue) {
                                                                          if (newValue != null) {
                                                                            controller.genderController.text = newValue;
                                                                          }
                                                                        },
                                                                        selectedItem: controller.genderController.text.isEmpty ? null : controller.genderController.text,
                                                                        dropdownDecoratorProps: DropDownDecoratorProps(
                                                                          dropdownSearchDecoration: InputDecoration(
                                                                            border: OutlineInputBorder(
                                                                              borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                              borderSide: BorderSide.none,
                                                                            ),
                                                                            enabledBorder: OutlineInputBorder(
                                                                              borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                              borderSide: BorderSide.none,
                                                                            ),
                                                                            disabledBorder: OutlineInputBorder(
                                                                              borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                              borderSide: BorderSide.none,
                                                                            ),
                                                                            focusedBorder: OutlineInputBorder(
                                                                              borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                              borderSide: BorderSide.none,
                                                                            ),
                                                                            isDense: true,
                                                                            // contentPadding: const EdgeInsets.symmetric(
                                                                            //   horizontal: 10.0,
                                                                            //   vertical: 15.0,
                                                                            // ),
                                                                            hintText: "Gender",
                                                                            hintStyle: GoogleFonts.notoSans(
                                                                              color: AppColors.hintTextColor,
                                                                              fontSize: 1.6 * SizeConfig.textMultiplier,
                                                                              fontWeight: FontWeight.w400,
                                                                            ),
                                                                            fillColor: AppColors.bgColor,
                                                                            filled: true,
                                                                            counterText: "",
                                                                          ),
                                                                          baseStyle: GoogleFonts.notoSans(
                                                                            color: AppColors.textColor,
                                                                            fontSize: 1.6 * SizeConfig.textMultiplier,
                                                                            fontWeight: FontWeight.w400,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(width: 2 *
                                                                  SizeConfig
                                                                      .widthMultiplier),
                                                              Expanded(
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    _buildLabel(
                                                                        "Blood Group"),
                                                                    CustomTextField(
                                                                      controller: controller
                                                                          .bloodGroupController,
                                                                      hintText: "Enter Blood Group",
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(height: 2 *
                                                              SizeConfig
                                                                  .heightMultiplier),
                                                          _buildLabel("Country"),
                                                          Container(
                                                            height: 5.5 * SizeConfig.heightMultiplier,
                                                            decoration: BoxDecoration(
                                                              color:AppColors.bgColor,
                                                              borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                              border: GradientBoxBorder(
                                                                gradient: LinearGradient(
                                                                  begin: Alignment.centerLeft,
                                                                  end: Alignment.centerRight,
                                                                  colors: [
                                                                    AppColors.gradient1,
                                                                    AppColors.gradient2,
                                                                  ],
                                                                  stops: [0.0755, 1.0424],
                                                                  transform: GradientRotation(271.06 * (3.14159 / 160)),
                                                                ),
                                                                width:  1,
                                                              ),
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: AppColors.shadowColor2,
                                                                  blurRadius: 25.0,
                                                                  spreadRadius: 0,
                                                                  offset: Offset(0, 7),
                                                                ),
                                                              ],
                                                            ),
                                                            child: DropdownSearch<String>(
                                                              items: ['United States', 'United Kingdom', 'Canada', 'Australia'],
                                                              popupProps: PopupProps.menu(
                                                                showSearchBox: false,
                                                                fit: FlexFit.loose,
                                                                menuProps: MenuProps(
                                                                  backgroundColor: AppColors.bgColor,
                                                                  elevation: 5,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(10),
                                                                  ),
                                                                ),
                                                                itemBuilder: (context, item, isSelected) {
                                                                  return ListTile(
                                                                    title: Text(
                                                                      item,
                                                                      style: GoogleFonts.notoSans(
                                                                        color: AppColors.textColor,
                                                                        fontWeight: FontWeight.w400,
                                                                        fontSize: 1.6 * SizeConfig.textMultiplier,
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                              onChanged: (String? newValue) {
                                                                if (newValue != null) {
                                                                  controller.countryController.text = newValue;
                                                                }
                                                              },
                                                              selectedItem: controller.countryController.text.isEmpty ? null : controller.countryController.text,
                                                              dropdownDecoratorProps: DropDownDecoratorProps(
                                                                dropdownSearchDecoration: InputDecoration(
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                    borderSide: BorderSide.none,
                                                                  ),
                                                                  enabledBorder: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                    borderSide: BorderSide.none,
                                                                  ),
                                                                  disabledBorder: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                    borderSide: BorderSide.none,
                                                                  ),
                                                                  focusedBorder: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(2.5 * SizeConfig.widthMultiplier),
                                                                    borderSide: BorderSide.none,
                                                                  ),
                                                                  isDense: true,
                                                                  // contentPadding: const EdgeInsets.symmetric(
                                                                  //   horizontal: 10.0,
                                                                  //   vertical: 15.0,
                                                                  // ),
                                                            hintText: "Select Country",
                                                                  hintStyle: GoogleFonts.notoSans(
                                                                    color: AppColors.hintTextColor,
                                                                    fontSize: 1.6 * SizeConfig.textMultiplier,
                                                                    fontWeight: FontWeight.w400,
                                                                  ),
                                                                  fillColor: AppColors.bgColor,
                                                                  filled: true,
                                                                  counterText: "",
                                                                ),
                                                                baseStyle: GoogleFonts.notoSans(
                                                                  color: AppColors.textColor,
                                                                  fontSize: 1.6 * SizeConfig.textMultiplier,
                                                                  fontWeight: FontWeight.w400,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(height: 2 *
                                                              SizeConfig
                                                                  .heightMultiplier),
                                                          _buildLabel(
                                                              "Citizen Verification ID"),
                                                          CustomTextField(
                                                            controller: controller
                                                                .citizenIdController,
                                                            hintText: "Enter Verification ID",
                                                            keyboardType: TextInputType.text,
                                                            textCapitalization: TextCapitalization.characters,
                                                          ),
                                                        ],
                                                      ),
                                                  SizedBox(height: 2 *
                                                      SizeConfig.heightMultiplier),
                                                  _buildLabel("Password"),
                                                  CustomTextField(
                                                    controller: controller.passwordController,
                                                    hintText: "Enter Password",
                                                    obscureText: controller.isPasswordVisible.value,
                                                    textCapitalization: TextCapitalization.none,
                                                    suffixIcon: IconButton(
                                                      icon: Icon(
                                                        controller.isPasswordVisible.value ? Remix.eye_off_line : Remix.eye_line,
                                                        color: AppColors.textColor,
                                                      ),
                                                      onPressed: () {
                                                        controller.isPasswordVisible.value = !controller.isPasswordVisible.value;
                                                      },
                                                    ),
                                                  ),
                                                  SizedBox(height: 2 *
                                                      SizeConfig.heightMultiplier),
                                                  _buildLabel("Confirm Password"),
                                                  CustomTextField(
                                                    controller: controller.confirmPasswordController,
                                                    hintText: "Enter Confirm Password",
                                                    obscureText: controller.isConfirmPasswordVisible.value,
                                                    textCapitalization: TextCapitalization.none,
                                                    textInputAction: TextInputAction.done,
                                                    onSubmitted: (_) {
                                                      FocusScope.of(context).unfocus();
                                                    },
                                                    suffixIcon: IconButton(
                                                      icon: Icon(
                                                        controller.isConfirmPasswordVisible.value ? Remix.eye_off_line : Remix.eye_line,
                                                        color: AppColors.textColor,
                                                      ),
                                                      onPressed: () {
                                                        controller.isConfirmPasswordVisible.value = !controller.isConfirmPasswordVisible.value;
                                                      },
                                                    ),
                                                      ),
                                                ]),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4 *
                                            SizeConfig.heightMultiplier,),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 5 *
                                                SizeConfig.widthMultiplier,
                                          ),
                                          child: CustButton(
                                            name: "Register",
                                            size: double.infinity,
                                            onSelected: (bool) {
                                              controller
                                                  .registerUser(); // Trigger registration
                                            },
                                          ),
                                        ),
                                        SizedBox(height: 4 *
                                            SizeConfig.heightMultiplier,),
                                        Obx(() {
                                          if (controller.registrationSuccess
                                              .value) {
                                            // Use Future.microtask to ensure the navigation happens after the current frame
                                            Future.microtask(() {
                                              if (controller.isDoctorSelected
                                                  .value == true) {
                                                Get.offAll(() =>
                                                    DoctorDashboardScreen());
                                              } else
                                              if (controller.isDoctorSelected
                                                  .value == false) {
                                                Get.offAll(() =>
                                                    ProceduresScreen());
                                              }
                                              controller.registrationSuccess
                                                  .value =
                                              false; // Reset the flag
                                            });
                                          }
                                          return SizedBox
                                              .shrink(); // Return an empty widget
                                        }),
                            ]),
                      )
                  ),
            )
        )
    );
  }
  Widget _buildLabel(String text) {
    return CustText(
        name: text,
        size: 1.6,
        color: AppColors.textColor,
        fontWeightName: FontWeight.w500);
  }
}