import 'package:get/get.dart';

class ProceduresController extends GetxController {
  final List<bool> checkboxValues = List.generate(5, (_) => false);

  final List<String> selectedProcedures = [];

  final Map<int, String> procedureNames = {
    0: 'Consultation',
    1: 'Tooth Pain',
    2: 'Cleaning',
    3: 'Braces',
    4: 'Dental Implant',
  };

  @override
  void onInit() {
    super.onInit();
    // Initialize state if needed
  }

  void toggleCheckbox(int index) {
    checkboxValues[index] = !checkboxValues[index];

    String procedure = procedureNames[index] ?? '';
    if (checkboxValues[index]) {
      selectedProcedures.add(procedure);
    } else {
      selectedProcedures.remove(procedure);
    }

    update();
  }

  int get selectedCount => selectedProcedures.length;

  bool get hasSelections => selectedProcedures.isNotEmpty;

  void clearSelections() {
    checkboxValues.fillRange(0, checkboxValues.length, false);
    selectedProcedures.clear();
    update();
  }

  @override
  void onClose() {
    // Don't delete the controller since it's permanent
    super.onClose();
  }
}