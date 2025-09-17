import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Observable variables
  final RxDouble totalBalance = 2450.0.obs;
  final RxDouble monthlyExpense = 320.50.obs;
  final RxDouble monthlyIncome = 2800.0.obs;
  
  // Recent expenses list
  final RxList<Map<String, dynamic>> recentExpenses = <Map<String, dynamic>>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadRecentExpenses();
  }
  
  void _loadRecentExpenses() {
    // Mock data - will be replaced with real data later
    recentExpenses.value = [
      {
        'id': '1',
        'title': 'Lunch at Restaurant',
        'amount': 25.50,
        'category': 'Food & Dining',
        'icon': '🍽️',
        'time': DateTime.now().subtract(const Duration(hours: 2)),
        'type': 'expense',
      },
      {
        'id': '2',
        'title': 'Fuel',
        'amount': 45.00,
        'category': 'Transportation',
        'icon': '🚗',
        'time': DateTime.now().subtract(const Duration(hours: 5)),
        'type': 'expense',
      },
      {
        'id': '3',
        'title': 'Shopping',
        'amount': 120.00,
        'category': 'Shopping',
        'icon': '🛍️',
        'time': DateTime.now().subtract(const Duration(days: 1)),
        'type': 'expense',
      },
    ];
  }
  
  void refreshDashboard() {
    _loadRecentExpenses();
    // Add more refresh logic here
  }
  
  double get balancePercentage => (monthlyExpense.value / monthlyIncome.value) * 100;
  
  bool get isOverBudget => monthlyExpense.value > monthlyIncome.value;
}
