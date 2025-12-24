import 'package:flutter/material.dart';

class AppointmentModel {
  DateTime selectedDate;
  String selectedPeriod;
  String selectedTime;
  List<String>? uploadedReports;
  String? selectedProcedure;
  String? selectedTeeth;
  double? advancePaymentAmount;
  bool isConfirmed;

  AppointmentModel({
    required this.selectedDate,
    required this.selectedPeriod,
    required this.selectedTime,
    this.uploadedReports,
    this.selectedProcedure,
    this.selectedTeeth,
    this.advancePaymentAmount,
    this.isConfirmed = false,
  });

  // Create a copy of the model with updated values
  AppointmentModel copyWith({
    DateTime? selectedDate,
    String? selectedPeriod,
    String? selectedTime,
    List<String>? uploadedReports,
    String? selectedProcedure,
    String? selectedTeeth,
    double? advancePaymentAmount,
    bool? isConfirmed,
  }) {
    return AppointmentModel(
      selectedDate: selectedDate ?? this.selectedDate,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      selectedTime: selectedTime ?? this.selectedTime,
      uploadedReports: uploadedReports ?? this.uploadedReports,
      selectedProcedure: selectedProcedure ?? this.selectedProcedure,
      selectedTeeth: selectedTeeth ?? this.selectedTeeth,
      advancePaymentAmount: advancePaymentAmount ?? this.advancePaymentAmount,
      isConfirmed: isConfirmed ?? this.isConfirmed,
    );
  }

  // Convert model to JSON
  Map<String, dynamic> toJson() {
    return {
      'selectedDate': selectedDate.toIso8601String(),
      'selectedPeriod': selectedPeriod,
      'selectedTime': selectedTime,
      'uploadedReports': uploadedReports,
      'selectedProcedure': selectedProcedure,
      'selectedTeeth': selectedTeeth,
      'advancePaymentAmount': advancePaymentAmount,
      'isConfirmed': isConfirmed,
    };
  }

  // Create model from JSON
  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      selectedDate: DateTime.parse(json['selectedDate']),
      selectedPeriod: json['selectedPeriod'],
      selectedTime: json['selectedTime'],
      uploadedReports: List<String>.from(json['uploadedReports'] ?? []),
      selectedProcedure: json['selectedProcedure'],
      selectedTeeth: json['selectedTeeth'],
      advancePaymentAmount: json['advancePaymentAmount'],
      isConfirmed: json['isConfirmed'] ?? false,
    );
  }
} 