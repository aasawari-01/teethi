import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class SubscriptionPlanController extends GetxController {
  var isBasicSelected = true.obs;

  void selectPlan(bool isBasic) {
    isBasicSelected.value = isBasic;
  }
}