import 'package:get/get.dart';
import 'package:teethi/constants/app_images.dart';

class PatientListController extends GetxController {
  var visibleActionIndex = (-1).obs;

  void toggleActionButtons(int index) {
    if (visibleActionIndex.value == index) {
      // If the tapped item's buttons are already visible, hide them
      visibleActionIndex.value = -1;
    } else {
      // Otherwise, show the buttons for the tapped item
      visibleActionIndex.value = index;
    }
  }

  // You would typically fetch your patient data here
  // For now, let's use a dummy list
  final List<Map<String, String>> patients = [
    {'name': 'Amir Shaikh', 'image': AppAssets.profile},
    {'name': 'Shahid Khan', 'image': AppAssets.profile},
    {'name': 'Ali Shaikh', 'image': AppAssets.profile},
    {'name': 'Nazima Shaikh', 'image': AppAssets.profile},
    {'name': 'Amir Shaikh', 'image': AppAssets.profile},
    {'name': 'Shahid Khan', 'image': AppAssets.profile},
    {'name': 'Ali Shaikh', 'image': AppAssets.profile},
    {'name': 'Nazima Shaikh', 'image': AppAssets.profile},
    {'name': 'Ali Shaikh', 'image': AppAssets.profile},
    {'name': 'Nazima Shaikh', 'image': AppAssets.profile},
  ];
}