import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../../../services/remote_services.dart';
import '../../../utils/validator.dart';

String FCMToken = "";
var name, email = "", loginstatus = false;

class LoginController extends GetxController {
  String userEmail = '';
  String userPassword = '';
  bool isSelected = true;
  var userNameController = TextEditingController();
  var passwordController = TextEditingController();
  var token, msg, name, email = "";
  bool isPatientUser = true;
  bool obscureText = true;

  // Observable to indicate login success
  var loginSuccess = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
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

  updateActiveStatus(bool flag) {
    isSelected = flag;
    if (flag == true) {
      isPatientUser = false;
    } else {
      isPatientUser = true;
    }
    update();
  }

  // Placeholder for login logic
  void loginUser() {
    // TODO: Implement actual login logic
    // Simulate successful login for now
    // In real implementation, set loginSuccess.value to true on success
    Future.delayed(Duration(seconds: 1), () {
      // Determine if the logged-in user is a doctor or patient
      // For now, we'll use the isSelected flag from the UI for simulation
      // In a real app, this would come from the login API response
      isPatientUser = !isSelected; // If isSelected (Doctor) is true, isPatientUser is false
      loginSuccess.value = true;
    });
  }

}
