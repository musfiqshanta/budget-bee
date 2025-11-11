import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/expenses_controller.dart';
import '../../../core/theme/app_theme.dart';

class AddExpenseView extends StatelessWidget {
  const AddExpenseView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ExpensesController>();

    // Auto-open category picker on first load
    if (controller.shouldAutoOpenCategoryPicker.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (controller.shouldAutoOpenCategoryPicker.value) {
          controller.shouldAutoOpenCategoryPicker.value = false;
          _showCategoryPicker(controller);
        }
      });
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundPrimary,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.textPrimary),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Plan an outcome',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_horiz, color: AppTheme.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category Section
                      _buildCategorySection(controller),
                      const SizedBox(height: 16),

                      // Amount Section
                      _buildAmountSection(controller),
                      const SizedBox(height: 16),

                      // Account Section
                      _buildAccountSection(controller),
                      const SizedBox(height: 16),

                      // Date Section
                      _buildDateSection(controller),
                      const SizedBox(height: 16),

                      // Time Section
                      _buildTimeSection(controller),
                      const SizedBox(height: 16),

                      // Name Section
                      _buildNameSection(controller),
                      const SizedBox(height: 20),

                      // More Section
                      _buildMoreSection(controller),

                      // Add bottom padding for fixed buttons
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),

              // Fixed Action Buttons at bottom
              _buildFixedActionButtons(controller),
            ],
          ),
          // Invisible overlay to dismiss dropdown when tapping outside
          Obx(
            () => controller.isDateDropdownOpen.value
                ? Positioned.fill(
                    child: GestureDetector(
                      onTap: () => controller.toggleDateDropdown(),
                      behavior: HitTestBehavior.translucent,
                      child: Container(color: Colors.transparent),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          // Dropdown overlay that appears on top of everything
          _buildDateDropdownOverlay(controller),
        ],
      ),
    );
  }

  Widget _buildCategorySection(ExpensesController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => GestureDetector(
            onTap: () => _showCategoryPicker(controller),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  // Find the selected category icon
                  Text(
                    controller.categories.firstWhere(
                      (cat) => cat['name'] == controller.selectedCategory.value,
                    )['icon'],
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    controller.selectedCategory.value,
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: AppTheme.textSecondary,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAmountSection(ExpensesController controller) {
    return Row(
      children: [
        // Amount Input
        Expanded(
          child: TextField(
            controller: controller.amountController,
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Amount',
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Currency Dropdown
        Obx(
          () => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: controller.selectedCurrency.value,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: AppTheme.textSecondary,
                  size: 16,
                ),
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                items: controller.currencies.map((currency) {
                  return DropdownMenuItem<String>(
                    value: currency,
                    child: Text(currency),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.selectedCurrency.value = newValue;
                  }
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Paid Toggle
        Obx(
          () => GestureDetector(
            onTap: controller.togglePaidStatus,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: controller.isPaid.value
                    ? Colors.purple
                    : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: controller.isPaid.value
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAccountSection(ExpensesController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Account',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: controller.selectedAccount.value,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: AppTheme.textSecondary,
                  size: 18,
                ),
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                items: controller.accounts.map((account) {
                  return DropdownMenuItem<String>(
                    value: account,
                    child: Text(account),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.selectedAccount.value = newValue;
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateSection(ExpensesController controller) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Date',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),
              Obx(
                () => GestureDetector(
                  onTap: () => _selectDate(controller),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '${controller.selectedDate.value.day} ${_getMonthName(controller.selectedDate.value.month)} ${controller.selectedDate.value.year}',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.calendar_today,
                          color: Colors.grey,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Today Button and Arrow (matching screenshot)
        Column(
          children: [
            const SizedBox(height: 22), // Align with date input
            GestureDetector(
              key: controller.dateButtonKey,
              onTap: () => controller.toggleDateDropdown(),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.secondaryBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Today text part
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: const Text(
                        'Today',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    // Arrow part (integrated)
                    Obx(
                      () => Container(
                        padding: const EdgeInsets.only(
                          right: 8,
                          top: 8,
                          bottom: 8,
                        ),
                        child: Icon(
                          controller.isDateDropdownOpen.value
                              ? Icons.keyboard_arrow_down
                              : Icons.keyboard_arrow_up,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeSection(ExpensesController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Time',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => GestureDetector(
            onTap: () => _selectTime(controller),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Text(
                    controller.selectedTime.value.format(Get.context!),
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.access_time, color: Colors.grey, size: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoreSection(ExpensesController controller) {
    return Obx(
      () => Column(
        children: [
          // MORE Button
          GestureDetector(
            onTap: () => controller.toggleMoreSection(),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'MORE',
                    style: TextStyle(
                      color: AppTheme.secondaryBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    controller.isMoreSectionExpanded.value
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_up,
                    color: AppTheme.secondaryBlue,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          // Expandable content
          if (controller.isMoreSectionExpanded.value) ...[
            const SizedBox(height: 16),

            // Notes Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: controller.notesController,
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 3,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Notes',
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Repeat Section
            _buildSimpleDropdown('Repeat', controller.selectedRepeat.value),

            const SizedBox(height: 16),

            // Remind Section
            _buildSimpleDropdown('Remind', controller.selectedRemind.value),

            const SizedBox(height: 16),

            // Color Section
            _buildColorSection(controller),

            const SizedBox(height: 16),

            // Image Upload Section
            _buildImageSection(controller),
          ],
        ],
      ),
    );
  }

  Widget _buildNameSection(ExpensesController controller) {
    return Container(
      child: TextField(
        controller: controller.nameController,
        style: TextStyle(
          color: AppTheme.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Name',
        ),
      ),
    );
  }

  Widget _buildSimpleDropdown(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.keyboard_arrow_down,
                color: AppTheme.textSecondary,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildColorSection(ExpensesController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Icon color',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: const LinearGradient(
              colors: [
                Colors.red,
                Colors.orange,
                Colors.yellow,
                Colors.green,
                Colors.blue,
                Colors.indigo,
                Colors.purple,
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection(ExpensesController controller) {
    return Row(
      children: [
        Text(
          'Image',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {
            // Handle image picker
          },
          child: Text(
            'Add',
            style: TextStyle(
              color: AppTheme.secondaryBlue,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.camera_alt,
            color: AppTheme.textSecondary,
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildFixedActionButtons(ExpensesController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundPrimary,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Create Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: controller.createExpense,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Create',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Cancel Button
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: controller.cancel,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCategoryPicker(ExpensesController controller) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Select Category',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Edit',
                      style: TextStyle(
                        color: AppTheme.secondaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ...controller.categories.map(
                (category) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    tileColor: AppTheme.backgroundSecondary,
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (category['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        category['icon'],
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                    title: Text(
                      category['name'],
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: AppTheme.textSecondary,
                      size: 16,
                    ),
                    onTap: () {
                      controller.selectCategory(category['name']);
                      Get.back();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _selectDate(ExpensesController controller) async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: controller.selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppTheme.secondaryBlue, // Blue primary color
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppTheme.textPrimary,
              secondary: AppTheme.secondaryBlue, // Blue secondary
              onSecondary: Colors.white,
            ),
            // Remove any orange colors
            inputDecorationTheme: InputDecorationTheme(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppTheme.secondaryBlue),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      controller.selectDate(picked);
    }
  }

  void _selectTime(ExpensesController controller) async {
    final TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: controller.selectedTime.value,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppTheme.secondaryBlue, // Blue primary color
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppTheme.textPrimary,
              secondary: AppTheme.secondaryBlue, // Blue secondary
              onSecondary: Colors.white,
            ),
            // Remove any orange colors
            inputDecorationTheme: InputDecorationTheme(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppTheme.secondaryBlue),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            // Ensure time picker uses blue
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Colors.white,
              hourMinuteTextColor: AppTheme.textPrimary,
              dayPeriodTextColor: AppTheme.textPrimary,
              dialHandColor: AppTheme.secondaryBlue,
              dialBackgroundColor: Colors.grey.shade100,
              hourMinuteColor: Colors.grey.shade100,
              dayPeriodColor: Colors.grey.shade100,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      controller.selectTime(picked);
    }
  }

  String _getMonthName(int month) {
    const months = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month];
  }

  Widget _buildDropdownItem(ExpensesController controller, String label) {
    return InkWell(
      onTap: () => controller.setQuickDate(label),
      child: Container(
        width: 120,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          label,
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildDateDropdownOverlay(ExpensesController controller) {
    return Obx(() {
      if (!controller.isDateDropdownOpen.value) {
        return const SizedBox.shrink();
      }

      // Get the position of the button
      final RenderBox? renderBox =
          controller.dateButtonKey.currentContext?.findRenderObject()
              as RenderBox?;

      if (renderBox == null) {
        return const SizedBox.shrink();
      }

      final position = renderBox.localToGlobal(Offset.zero);
      final size = renderBox.size;

      return Positioned(
        top: position.dy + size.height - 70,
        right: 16,
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDropdownItem(controller, 'Today'),
                _buildDropdownItem(controller, 'Yesterday'),
                _buildDropdownItem(controller, 'Tomorrow'),
              ],
            ),
          ),
        ),
      );
    });
  }
}
