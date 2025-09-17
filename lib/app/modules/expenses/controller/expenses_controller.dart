import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExpensesController extends GetxController {
  // Form controllers
  final amountController = TextEditingController();
  final nameController = TextEditingController();
  final notesController = TextEditingController();

  // Observable variables
  final RxString selectedCategory = 'Supermarket'.obs;
  final RxString selectedCurrency = 'USD'.obs;
  final RxString selectedAccount = 'None'.obs;
  final RxString selectedRepeat = 'Does not repeat'.obs;
  final RxString selectedRemind = "Don't remind".obs;
  final RxString selectedGoalOrDebt = 'None'.obs;

  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final Rx<TimeOfDay> selectedTime = TimeOfDay.now().obs;
  final RxBool isPaid = true.obs;
  final RxDouble selectedIconColor = 0.0.obs; // Hue value for color picker

  // Category data
  final RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[
    {'name': 'Supermarket', 'icon': '🛒', 'color': Colors.orange},
    {'name': 'Clothing', 'icon': '👕', 'color': Colors.blue},
    {'name': 'House', 'icon': '🏠', 'color': Colors.grey},
    {'name': 'Entertainment', 'icon': '🎭', 'color': Colors.pink},
    {'name': 'Transport', 'icon': '🚗', 'color': Colors.blue},
    {'name': 'Gifts', 'icon': '🎁', 'color': Colors.red},
    {'name': 'Travel', 'icon': '✈️', 'color': Colors.blue},
    {'name': 'Education', 'icon': '📚', 'color': Colors.green},
  ].obs;

  final RxList<String> currencies = <String>['USD', 'EUR', 'GBP', 'JPY'].obs;
  final RxList<String> accounts = <String>[
    'None',
    'Cash',
    'Credit Card',
    'Bank Account',
  ].obs;
  final RxList<String> repeatOptions = <String>[
    'Does not repeat',
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ].obs;
  final RxList<String> remindOptions = <String>[
    "Don't remind",
    '5 minutes before',
    '10 minutes before',
    '30 minutes before',
    '1 hour before',
  ].obs;
  final RxList<String> goalOrDebtOptions = <String>[
    'None',
    'Savings Goal',
    'Debt Payment',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with current date and time
    selectedDate.value = DateTime.now();
    selectedTime.value = TimeOfDay.now();
  }

  @override
  void onClose() {
    amountController.dispose();
    nameController.dispose();
    notesController.dispose();
    super.onClose();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void selectTime(TimeOfDay time) {
    selectedTime.value = time;
  }

  void togglePaidStatus() {
    isPaid.value = !isPaid.value;
  }

  void updateIconColor(double hue) {
    selectedIconColor.value = hue;
  }

  void createExpense() {
    if (amountController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter an amount',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Create expense logic here
    final expense = {
      'amount': double.tryParse(amountController.text) ?? 0.0,
      'category': selectedCategory.value,
      'currency': selectedCurrency.value,
      'account': selectedAccount.value,
      'date': selectedDate.value,
      'time': selectedTime.value,
      'name': nameController.text,
      'notes': notesController.text,
      'repeat': selectedRepeat.value,
      'remind': selectedRemind.value,
      'goalOrDebt': selectedGoalOrDebt.value,
      'isPaid': isPaid.value,
      'iconColor': selectedIconColor.value,
      'createdAt': DateTime.now(),
    };

    print('Creating expense: $expense');

    Get.snackbar(
      'Success',
      'Expense created successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // Navigate back
    Get.back();
  }

  void cancel() {
    Get.back();
  }
}
