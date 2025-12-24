import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get_storage/get_storage.dart';

import '../../../utils/validator.dart';
import '../../../utils/api_client.dart';
import '../../drawer/drawer_screen.dart' as custom_drawer;


String FCMToken = "";
var name, email = "", loginstatus = false;

class RegisterController extends GetxController {
  String userEmail = '';
  String userPassword = '';
  bool isSelected = true;
  var userNameController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var firstController = TextEditingController();
  var lastController = TextEditingController();
  var dobController = TextEditingController();
  var ageController = TextEditingController();
  var genderController = TextEditingController();
  var bloodGroupController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController citizenIdController = TextEditingController();
  final TextEditingController healthAuthorityController = TextEditingController();
  final TextEditingController specializationController = TextEditingController();

  var token, msg, name, email = "";
  bool isPatientUser = true;
  bool obscureText = true;
  var isDoctorSelected = Rx<bool?>(null); // Changed from false.obs to null
  var selectedType = Rx<String?>(null);
  var isAnimating = false.obs;

  // Observable to indicate registration success
  var registrationSuccess = false.obs;

  var isPasswordVisible = true.obs;
  var isConfirmPasswordVisible = true.obs;

  @override
  void onInit() {
    super.onInit();
    // Retrieve user type from GetStorage on initialization
    bool? storedUserType = ApiClient.box.read<bool>('userType');
    if (storedUserType != null) {
      isDoctorSelected.value = storedUserType;
    } else {
      isDoctorSelected.value = null; // Default or initial state if not stored
    }
  }

  void UpdateObscure(pass) {
    if (pass) {
      obscureText = false;
    } else {
      obscureText = true;
    }
    update();
  }

  checkUpdate() {
    //status = 0;
    msg = msg;
    print("msg ::  $msg");
    update();
  }

  Validation() {
    userEmail = Validator.validateEmail(userNameController.text);
    userPassword = Validator.validatePassword(passwordController.text);
    update();
  }

  cleanData() {
    userNameController.text = '';
    passwordController.text = '';
    update();
  }

  void selectAndSaveUserType(bool isDoctor) {
    isDoctorSelected.value = isDoctor;
    // Save the selected user type to GetStorage
    ApiClient.box.write('userType', isDoctor);
    
    // Update drawer controller if it exists
    try {
      final drawerController = Get.find<custom_drawer.DrawerController>();
      drawerController.isDoctor.value = isDoctor;
    } catch (e) {
      // DrawerController might not be initialized yet, which is fine
    }

    // Clear relevant controllers based on selected type
    if (isDoctor) {
      dobController.clear();
      ageController.clear();
      genderController.clear();
      bloodGroupController.clear();
      countryController.clear();
      citizenIdController.clear();
    } else {
      healthAuthorityController.clear();
      specializationController.clear();
    }
    update();
  }

  void registerUser() {
    // TODO: Implement actual registration logic
    // Simulate successful registration for now
    // In real implementation, set registrationSuccess.value to true on success
    Future.delayed(Duration(seconds: 1), () {
      registrationSuccess.value = true;
    });
  }

  @override
  void onClose() {
    firstController.dispose();
    lastController.dispose();
    dobController.dispose();
    ageController.dispose();
    genderController.dispose();
    bloodGroupController.dispose();
    emailController.dispose();
    passwordController.dispose();
    mobileController.dispose();
    countryController.dispose();
    citizenIdController.dispose();
    healthAuthorityController.dispose();
    specializationController.dispose();
    super.onClose();
  }
}
