class AppConstants {
  // App Information
  static const String appName = 'Budget Bee';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Smart Expense Manager';
  
  // Default Expense Categories
  static const List<Map<String, dynamic>> defaultCategories = [
    {
      'name': 'Food & Dining',
      'icon': '🍽️',
      'color': 0xFF4CAF50,
      'type': 'expense',
    },
    {
      'name': 'Transportation',
      'icon': '🚗',
      'color': 0xFF2196F3,
      'type': 'expense',
    },
    {
      'name': 'Shopping',
      'icon': '🛍️',
      'color': 0xFF9C27B0,
      'type': 'expense',
    },
    {
      'name': 'Entertainment',
      'icon': '🎬',
      'color': 0xFFFF9800,
      'type': 'expense',
    },
    {
      'name': 'Healthcare',
      'icon': '🏥',
      'color': 0xFFE91E63,
      'type': 'expense',
    },
    {
      'name': 'Education',
      'icon': '📚',
      'color': 0xFF607D8B,
      'type': 'expense',
    },
    {
      'name': 'Utilities',
      'icon': '💡',
      'color': 0xFF795548,
      'type': 'expense',
    },
    {
      'name': 'Housing',
      'icon': '🏠',
      'color': 0xFF8BC34A,
      'type': 'expense',
    },
    {
      'name': 'Salary',
      'icon': '💰',
      'color': 0xFF4CAF50,
      'type': 'income',
    },
    {
      'name': 'Freelance',
      'icon': '💼',
      'color': 0xFF2196F3,
      'type': 'income',
    },
    {
      'name': 'Investment',
      'icon': '📈',
      'color': 0xFF9C27B0,
      'type': 'income',
    },
    {
      'name': 'Other Income',
      'icon': '🎯',
      'color': 0xFFFF9800,
      'type': 'income',
    },
  ];
  
  // Currency Options
  static const List<String> supportedCurrencies = [
    'USD',
    'EUR',
    'GBP',
    'JPY',
    'CAD',
    'AUD',
    'CHF',
    'CNY',
    'INR',
    'BDT', // Bangladeshi Taka
  ];
  
  // Default Currency
  static const String defaultCurrency = 'USD';
  
  // Date Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'MMM dd, yyyy HH:mm';
  
  // Storage Keys
  static const String userPreferencesKey = 'user_preferences';
  static const String expensesKey = 'expenses';
  static const String categoriesKey = 'categories';
  static const String budgetsKey = 'budgets';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double cardElevation = 2.0;
  
  // Chart Colors
  static const List<int> chartColors = [
    0xFF4CAF50, // Green
    0xFF2196F3, // Blue
    0xFF9C27B0, // Purple
    0xFFFF9800, // Orange
    0xFFE91E63, // Pink
    0xFF607D8B, // Blue Grey
    0xFF795548, // Brown
    0xFF8BC34A, // Light Green
    0xFFFFC107, // Amber
    0xFF00BCD4, // Cyan
  ];
}
