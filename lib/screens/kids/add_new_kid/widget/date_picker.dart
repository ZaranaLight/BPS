import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DatePickerDialog {
  static Future<void> show({required Function(DateTime) onDateSelected}) async {
    DateTime selectedDate = DateTime.now();

    DateTime? picked = await showDatePicker(
      context: Get.context!, // Get context globally
      initialDate: selectedDate,
      firstDate: DateTime(2015, 8),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      onDateSelected(picked);
    }
  }
}
