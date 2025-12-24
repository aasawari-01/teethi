import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:teethi/constants/app_images.dart';

import '../model/doctor_list_model.dart';

class DoctorListController extends GetxController {
  // List of doctors
  final RxList<Doctor> doctors = <Doctor>[].obs;

  // Loading state
  final RxBool isLoading = false.obs;

  // Search query
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadDoctors();
  }

  // Load initial doctors data
  void loadDoctors() {
    isLoading.value = true;

    // Simulated data - replace with actual API call
    doctors.value = [
      Doctor(
        id: '1',
        name: 'Dr. Nazima Shaikh',
        qualification: 'BDS',
        imageUrl: AppAssets.profile2,
        consultationFee: 500,
        specialization: 'Dentist',
        experience: '8 years',
        rating: 4.5,
      ),
      Doctor(
        id: '2',
        name: 'Dr. Amir Shaikh',
        qualification: 'BDS',
        imageUrl: AppAssets.profile2,
        consultationFee: 500,
        specialization: 'Orthodontist',
        experience: '10 years',
        rating: 4.8,
      ),
      // Add more doctors as needed
    ];

    isLoading.value = false;
  }

  // Search doctors by name or specialization
  void searchDoctors(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      loadDoctors();
      return;
    }

    final lowercaseQuery = query.toLowerCase();
    final filteredDoctors = doctors.where((doctor) {
      return doctor.name.toLowerCase().contains(lowercaseQuery) ||
          doctor.specialization.toLowerCase().contains(lowercaseQuery);
    }).toList();

    doctors.value = filteredDoctors;
  }

  // Book appointment with a doctor
  Future<void> bookAppointment(Doctor doctor) async {
    try {
      isLoading.value = true;

      // Add your booking logic here
      // Example: API call to book appointment
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call

      Get.snackbar(
        'Success',
        'Appointment booked with ${doctor.name}',
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate to appointment confirmation screen
      Get.toNamed('/appointment-confirmation', arguments: doctor);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to book appointment. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Sort doctors by rating
  void sortByRating() {
    doctors.sort((a, b) => b.rating.compareTo(a.rating));
    doctors.refresh();
  }

  // Sort doctors by consultation fee
  void sortByFee() {
    doctors.sort((a, b) => a.consultationFee.compareTo(b.consultationFee));
    doctors.refresh();
  }
}
