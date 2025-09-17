import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ExpensesView extends StatelessWidget {
  const ExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: Column(
        children: [
          // Top Header
          _buildTopHeader(),

          // Input Section
          _buildInputSection(),

          // Calculator Keypad
          Expanded(child: _buildCalculatorKeypad()),
        ],
      ),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
      child: Row(
        children: [
          // Hamburger Menu
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.backgroundSecondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.menu_rounded,
              color: AppTheme.textPrimary,
              size: 24,
            ),
          ),

          const Spacer(),

          // Total Balance
          Text(
            '\$32,500.00',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),

          const Spacer(),

          // Edit Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.backgroundSecondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.edit_rounded,
              color: AppTheme.textPrimary,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.backgroundCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Payment Method and Category Selection
          Row(
            children: [
              // Payment Method Dropdown
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundSecondary,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.primaryOrange.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.camera_alt_rounded,
                        color: AppTheme.primaryOrange,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Cash',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppTheme.textSecondary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Category Dropdown
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundSecondary,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.secondaryGreen.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text('👕', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        'Shopping',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppTheme.textSecondary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Expenses Label
          Text(
            'Expenses',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),

          const SizedBox(height: 16),

          // Amount Input Field
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: AppTheme.backgroundSecondary,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.primaryOrange.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Text(
                  '\$',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryOrange,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '25.00',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
                // Blinking cursor
                Container(width: 2, height: 32, color: AppTheme.primaryOrange),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Comment Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.backgroundSecondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.comment_outlined,
                  color: AppTheme.textLight,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  'Add comment...',
                  style: TextStyle(color: AppTheme.textLight, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalculatorKeypad() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        children: [
          // First Row
          Row(
            children: [
              Expanded(child: _buildKeypadButton('1')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('2')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('3')),
            ],
          ),

          const SizedBox(height: 12),

          // Second Row
          Row(
            children: [
              Expanded(child: _buildKeypadButton('4')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('5')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('6')),
            ],
          ),

          const SizedBox(height: 12),

          // Third Row
          Row(
            children: [
              Expanded(child: _buildKeypadButton('7')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('8')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('9')),
            ],
          ),

          const SizedBox(height: 12),

          // Fourth Row
          Row(
            children: [
              Expanded(child: _buildKeypadButton('\$')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('0')),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton(',')),
            ],
          ),

          const SizedBox(height: 12),

          // Bottom Row
          Row(
            children: [
              Expanded(child: _buildKeypadButton('⌫', isDelete: true)),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('📅', isCalendar: true)),
              const SizedBox(width: 12),
              Expanded(child: _buildKeypadButton('✓', isConfirm: true)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeypadButton(
    String text, {
    bool isDelete = false,
    bool isCalendar = false,
    bool isConfirm = false,
  }) {
    Color backgroundColor;
    Color textColor;

    if (isDelete) {
      backgroundColor = AppTheme.secondaryRed;
      textColor = Colors.white;
    } else if (isCalendar) {
      backgroundColor = AppTheme.secondaryBlue;
      textColor = Colors.white;
    } else if (isConfirm) {
      backgroundColor = AppTheme.textPrimary;
      textColor = Colors.white;
    } else {
      backgroundColor = AppTheme.backgroundCard;
      textColor = AppTheme.textPrimary;
    }

    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: text == '⌫'
            ? Icon(Icons.backspace_rounded, color: textColor, size: 24)
            : text == '📅'
            ? Icon(Icons.calendar_today_rounded, color: textColor, size: 24)
            : text == '✓'
            ? Icon(Icons.check_rounded, color: textColor, size: 24)
            : Text(
                text,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
      ),
    );
  }
}
