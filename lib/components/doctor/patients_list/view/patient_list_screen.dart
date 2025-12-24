import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teethi/components/doctor/patients_list/view/payment_screen.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/utils/size_config.dart';
import 'package:teethi/widgets/custom_app_bar.dart';

import '../controller/patient_list_controller.dart';
import 'patient_list_item.dart';

class PatientListScreen extends StatelessWidget {
  final PatientListController controller = Get.put(PatientListController());

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
     title: 'Patient List',
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical:  2* SizeConfig.heightMultiplier),
        itemCount: controller.patients.length,
        itemBuilder: (context, index) {
          final patient = controller.patients[index];
          return GestureDetector(
            onTap: () => Get.to(()=>PaymentScreen()),
            child: PatientListItem(
              index: index,
              name: patient['name']!,
              imagePath: patient['image']!,
              controller: controller,
            ),
          );
        },
      ),
    );
  }
}