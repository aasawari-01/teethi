import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:teethi/components/onboarding/view/onboarding_view.dart';
import 'package:teethi/utils/api_client.dart';
import 'package:teethi/utils/size_config.dart';

import 'bindings/app_bindings.dart';
import 'components/doctor/dashboard/view/doctor_dashboard_screen.dart';
import 'components/patient/dashboard/view/home.dart';
import 'components/auth/view/registration_type_screen.dart';
import 'components/auth/view/register_view.dart';
import 'constants/colors.dart';

Future<void> main() async {
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, constraints) {
          return OrientationBuilder(
              builder: (context, orientation) {
                SizeConfig().init(constraints, orientation);
                return GetMaterialApp(
                  theme: ThemeData(
                    scaffoldBackgroundColor: AppColors.bgColor,
                    useMaterial3: true,
                  ),
                  initialBinding: AppBindings(),
                  initialRoute: '/',
                  getPages: [
                    GetPage(name: '/', page: () => _getInitialScreen()),
                    GetPage(name: '/registration-type', page: () => RegistrationTypeScreen()),
                    GetPage(name: '/register', page: () => RegisterView()),
                    GetPage(name: '/doctor-dashboard', page: () => DoctorDashboardScreen()),
                    GetPage(name: '/patient-dashboard', page: () => ProceduresScreen()),
                  ],
                  debugShowCheckedModeBanner: false,
                );
              }
            );
          }
        );
  }

  Widget _getInitialScreen() {
    final isDoctor = ApiClient.box.read<bool>('userType');
    if (isDoctor != null) {
      return isDoctor ? DoctorDashboardScreen() : ProceduresScreen();
    }
    return OnboardingView();
  }
}

