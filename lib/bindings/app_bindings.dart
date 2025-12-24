import 'package:get/get.dart';
import '../components/auth/controller/register_controller.dart';
import '../components/auth/controller/login_controller.dart';
import '../components/patient/dashboard/controller/ProceduresController.dart';
import '../components/doctor/dashboard/controller/doctor_dashboard_controller.dart';
import '../components/doctor/appointments/controller/new_appointments_controller.dart';
import '../components/doctor/patients_list/controller/patient_list_controller.dart';
import '../components/drawer/drawer_screen.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(DrawerController(), permanent: true);
    Get.put(RegisterController(), permanent: true);
    Get.put(LoginController(), permanent: true);
    Get.put(ProceduresController(), permanent: true);
    Get.put(DoctorDashboardController(), permanent: true);
    Get.put(NewAppointmentsController(), permanent: true);
    Get.put(PatientListController(), permanent: true);
  }
} 