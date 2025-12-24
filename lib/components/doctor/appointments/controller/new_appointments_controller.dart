import 'package:get/get.dart';

class NewAppointmentsController extends GetxController {
  var selectedTabIndex = 0.obs;

  void changeTab(int index) {
    selectedTabIndex.value = index;
  }

  // You'll need observable lists for each tab's appointments
  // For now, we can use dummy data or empty lists

  // Example list (replace with actual data models)
  final confirmedAppointments = [].obs;
  final notConfirmedAppointments = [].obs;
  final cancelledAppointments = [].obs;
  final rescheduledAppointments = [].obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: Fetch initial data for tabs
    // For now, populate with some dummy data if needed for testing UI
  }
} 