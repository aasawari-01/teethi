import 'package:get/get.dart';
import '../model/appointment_model.dart';

class AppointmentController extends GetxController {
  final _appointment = AppointmentModel(
    selectedDate: DateTime.now(),
    selectedPeriod: 'Morning',
    selectedTime: '8.00 AM',
  ).obs;
  
  final _isLoading = false.obs;
  final _error = RxnString();

  // Getters
  AppointmentModel get appointment => _appointment.value;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;

  // Time slots configuration
  final Map<String, List<String>> timeSlots = {
    'Morning': ['8.00 AM', '9.30 AM', '11.00 AM', '12.00 PM'],
    'Afternoon': ['1.00 PM', '2.30 PM', '4.00 PM', '5.30 PM'],
    'Evening': ['6.00 PM', '7.30 PM', '9.00 PM', '10.30 PM'],
  };

  // Update date selection
  void selectDate(DateTime date) {
    _appointment.update((val) {
      if (val != null) {
        _appointment.value = val.copyWith(selectedDate: date);
      }
    });
  }

  // Update period selection
  void selectPeriod(String period) {
    if (timeSlots.containsKey(period)) {
      _appointment.update((val) {
        if (val != null) {
          _appointment.value = val.copyWith(
            selectedPeriod: period,
            selectedTime: timeSlots[period]!.first,
          );
        }
      });
    }
  }

  // Update time selection
  void selectTime(String time) {
    if (timeSlots[_appointment.value.selectedPeriod]!.contains(time)) {
      _appointment.update((val) {
        if (val != null) {
          _appointment.value = val.copyWith(selectedTime: time);
        }
      });
    }
  }

  // Update procedure selection
  void selectProcedure(String procedure) {
    _appointment.update((val) {
      if (val != null) {
        _appointment.value = val.copyWith(selectedProcedure: procedure);
      }
    });
  }

  // Update teeth selection
  void selectTeeth(String teeth) {
    _appointment.update((val) {
      if (val != null) {
        _appointment.value = val.copyWith(selectedTeeth: teeth);
      }
    });
  }

  // Add uploaded report
  void addUploadedReport(String reportPath) {
    _appointment.update((val) {
      if (val != null) {
        final reports = List<String>.from(val.uploadedReports ?? []);
        reports.add(reportPath);
        _appointment.value = val.copyWith(uploadedReports: reports);
      }
    });
  }

  // Remove uploaded report
  void removeUploadedReport(String reportPath) {
    _appointment.update((val) {
      if (val != null) {
        final reports = List<String>.from(val.uploadedReports ?? []);
        reports.remove(reportPath);
        _appointment.value = val.copyWith(uploadedReports: reports);
      }
    });
  }

  // Update advance payment amount
  void updateAdvancePayment(double amount) {
    _appointment.update((val) {
      if (val != null) {
        _appointment.value = val.copyWith(advancePaymentAmount: amount);
      }
    });
  }

  // Validate appointment data
  // bool validateAppointment() {
  //   if (_appointment.value.selectedProcedure == null) {
  //     _error.value = 'Please select a procedure';
  //     return false;
  //   }
  //   if (_appointment.value.selectedTeeth == null) {
  //     _error.value = 'Please select affected teeth';
  //     return false;
  //   }
  //   if (_appointment.value.advancePaymentAmount == null) {
  //     _error.value = 'Please complete advance payment';
  //     return false;
  //   }
  //   _error.value = null;
  //   return true;
  // }

  // Book appointment
  Future<bool> bookAppointment() async {
    // if (!validateAppointment()) {
    //   return false;
    // }

    try {
      _isLoading.value = true;
      _error.value = null;

      // TODO: Implement API call to book appointment
      await Future.delayed(Duration(seconds: 2)); // Simulated API call

      _appointment.update((val) {
        if (val != null) {
          _appointment.value = val.copyWith(isConfirmed: true);
        }
      });
      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      _error.value = 'Failed to book appointment: ${e.toString()}';
      return false;
    }
  }

  // Cancel appointment
  Future<bool> cancelAppointment() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      // TODO: Implement API call to cancel appointment
      await Future.delayed(Duration(seconds: 2)); // Simulated API call

      _appointment.update((val) {
        if (val != null) {
          _appointment.value = val.copyWith(isConfirmed: false);
        }
      });
      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      _error.value = 'Failed to cancel appointment: ${e.toString()}';
      return false;
    }
  }
} 