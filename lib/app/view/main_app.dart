import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/theme/app_theme.dart';
import '../routes/app_pages.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Budget Bee',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
      getPages: AppPages.routes,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  bool _showButtons = false;

  // App pages with actual views (only 3 pages now)
  final List<Widget> _pages = [
    // DASHBOARD PAGE - Beautiful design with new header
    const DashboardPageWithNewHeader(),

    // REPORTS PAGE
    Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bar_chart_rounded, size: 100, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'REPORTS',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Charts & Analytics',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    ),

    // PROFILE PAGE
    Scaffold(
      backgroundColor: Colors.purple.shade50,
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_rounded, size: 100, color: Colors.purple),
            SizedBox(height: 20),
            Text(
              'PROFILE',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Settings & Account',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _currentIndex == 0
          ? AppTheme.backgroundPrimary
          : (_currentIndex == 1
                ? Colors.orange.shade50
                : Colors.purple.shade50),
      body: Stack(
        children: [
          _pages[_currentIndex],
          // Animated expandable buttons - always present for smooth hide animation
          // Expense Button
          Positioned(
            bottom: 90,
            right: 16,
            child: AnimatedOpacity(
              opacity: _showButtons ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: AnimatedSlide(
                offset: _showButtons ? Offset.zero : const Offset(0, 1),
                duration: const Duration(milliseconds: 200),
                child: SizedBox(
                  height: 40, // Reduced height
                  width: 120, // Fixed width
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFff6b6b), // Coral red
                          Color(0xFFee5a24), // Orange red
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFff6b6b).withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: FloatingActionButton.extended(
                      onPressed: () {
                        setState(() {
                          _showButtons = false;
                        });
                        print(
                          'Navigating to ADD_EXPENSE: ${Routes.ADD_EXPENSE}',
                        );
                        Get.toNamed(Routes.ADD_EXPENSE);
                      },
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      icon: const Icon(Icons.trending_down, size: 16),
                      label: const Text(
                        'Expense',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      elevation: 0,
                      extendedPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Income Button
          Positioned(
            bottom: 140, // More gap between buttons
            right: 16,
            child: AnimatedOpacity(
              opacity: _showButtons ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: AnimatedSlide(
                offset: _showButtons ? Offset.zero : const Offset(0, 1),
                duration: const Duration(milliseconds: 200),
                child: SizedBox(
                  height: 40, // Reduced height
                  width: 120, // Fixed width
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF26de81), // Bright green
                          Color(0xFF20bf6b), // Deep green
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF26de81).withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: FloatingActionButton.extended(
                      onPressed: () {
                        setState(() {
                          _showButtons = false;
                        });
                      },
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      icon: const Icon(Icons.trending_up, size: 16),
                      label: const Text(
                        'Income',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      elevation: 0,
                      extendedPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2196F3), // Beautiful blue
              Color(0xFF0D47A1), // Deep blue
            ],
            stops: [0.0, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2196F3).withOpacity(0.4),
              spreadRadius: 1,
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: const Color(0xFF0D47A1).withOpacity(0.2),
              spreadRadius: 3,
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: FloatingActionButton(
            onPressed: () {
              setState(() {
                _showButtons = !_showButtons;
              });
            },
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: AnimatedRotation(
                turns: _showButtons ? 0.125 : 0,
                duration: const Duration(milliseconds: 300),
                child: AnimatedScale(
                  scale: _showButtons ? 0.9 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    _showButtons ? Icons.close : Icons.add,
                    size: 30,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          print('Switched to tab: $index');
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.primaryOrange,
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        elevation: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart_rounded),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Dashboard Page with New Header Design
class DashboardPageWithNewHeader extends StatefulWidget {
  const DashboardPageWithNewHeader({super.key});

  @override
  State<DashboardPageWithNewHeader> createState() =>
      _DashboardPageWithNewHeaderState();
}

class _DashboardPageWithNewHeaderState
    extends State<DashboardPageWithNewHeader> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    // Auto-scroll to today's date after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToTodaysDate();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTodaysDate() {
    final today = DateTime.now().day; // Get today's date (1-31)
    final barWidth = 18.0; // Width per day
    final totalWidth = 31 * barWidth; // Total chart width
    final screenWidth =
        MediaQuery.of(context).size.width -
        70; // Available width (minus Y-axis and padding)

    // Calculate scroll position to center today's date
    final targetPosition =
        (today - 1) * barWidth - (screenWidth / 2) + (barWidth / 2);

    // Ensure we don't scroll beyond bounds
    final maxScroll = totalWidth - screenWidth;
    final scrollPosition = targetPosition.clamp(
      0.0,
      maxScroll > 0 ? maxScroll : 0.0,
    );

    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        scrollPosition,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // New Header Section (from DashboardView)
        _buildTopHeader(),

        // Navigation Tabs with Month Selector
        _buildNavigationTabsWithMonth(),

        // Original Main Content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Original Bar Chart
                _buildBarChart(),
                const SizedBox(height: 24),

                // Original Quick Stats Cards
                _buildQuickStats(),
                const SizedBox(height: 24),

                // Original Expense Categories List
                _buildExpenseCategories(),

                // Add some bottom padding for the navigation bar
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopHeader() {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Profile Avatar
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  image: const DecorationImage(
                    image: NetworkImage('https://via.placeholder.com/40'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Gemini AI Icon
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  'assets/svg/gemini-color.svg',
                  width: 20,
                  height: 20,
                ),
              ),

              const Spacer(),

              // August Balance Dropdown
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'August',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.grey.shade600,
                      size: 18,
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Chart Icon
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.trending_up,
                  color: Colors.grey.shade600,
                  size: 20,
                ),
              ),

              const SizedBox(width: 12),

              // Menu Dots
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.more_vert,
                  color: Colors.grey.shade600,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationTabsWithMonth() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Column(
        children: [
          // Main Balance Amount
          Text(
            '-\$550.00',
            style: TextStyle(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Month Tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['JUN 25', 'JUL 25', 'AUG 25', 'SEP 25', 'OCT 25'].map((
                month,
              ) {
                final isSelected = month == 'AUG 25';
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.secondaryBlue
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.secondaryBlue
                          : Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    month,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey.shade600,
                      fontSize: 14,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),

          // Small Income & Expenses Cards
          Row(
            children: [
              // Income Card - Green background
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981), // Green background
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.trending_up,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Income',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Text(
                            '\$1000000',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // Expenses Card - Red background
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444), // Red background
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.trending_down,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Expenses',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Text(
                            '\$0.00',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Generate sample expense data for the month
  List<BarChartGroupData> _generateMonthlyExpenseData() {
    // Sample expense data for August (31 days)
    final expenseAmounts = [
      45, 0, 120, 80, 200, 0, 150, 90, 60, 180, // Days 1-10
      0, 250, 40, 95, 300, 0, 75, 130, 220, 50, // Days 11-20
      0, 180, 110, 90, 160, 0, 280, 70, 140, 200, 85, // Days 21-31
    ];

    return expenseAmounts.asMap().entries.map((entry) {
      final index = entry.key;
      final amount = entry.value.toDouble();
      final isToday =
          (index + 1) ==
          DateTime.now().day; // Check if this bar represents today

      // Use different colors based on expense amount
      Color barColor;
      if (isToday) {
        // Highlight today's bar with primary orange color
        barColor = AppTheme.primaryOrange;
      } else if (amount == 0) {
        barColor = Colors.grey.shade300;
      } else if (amount < 100) {
        barColor = AppTheme.secondaryGreen;
      } else if (amount < 200) {
        barColor = AppTheme.secondaryBlue;
      } else {
        barColor = AppTheme.secondaryRed;
      }

      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: amount,
            color: barColor,
            width: 8, // Made thinner to fit all 31 days
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(3),
              topRight: Radius.circular(3),
            ),
          ),
        ],
      );
    }).toList();
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildYAxisLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Text(
        label,
        style: TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildBarChart() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Expenses',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              // Legend
              Row(
                children: [
                  _buildLegendItem(AppTheme.secondaryGreen, 'Low'),
                  const SizedBox(width: 8),
                  _buildLegendItem(AppTheme.secondaryBlue, 'Medium'),
                  const SizedBox(width: 8),
                  _buildLegendItem(AppTheme.secondaryRed, 'High'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 220,
            child: Row(
              children: [
                // Fixed Y-axis labels
                SizedBox(
                  width: 50,
                  height: 220,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Y-axis labels from top to bottom
                      _buildYAxisLabel('\$500'),
                      _buildYAxisLabel('\$400'),
                      _buildYAxisLabel('\$300'),
                      _buildYAxisLabel('\$200'),
                      _buildYAxisLabel('\$100'),
                      _buildYAxisLabel('\$0'),
                    ],
                  ),
                ),

                // Vertical line separator
                Container(
                  width: 1,
                  height: 190,
                  color: Colors.grey.shade300,
                  margin: const EdgeInsets.only(bottom: 30),
                ),

                // Scrollable chart area
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: 31 * 18.0, // 18 pixels per day for 31 days
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceEvenly,
                          maxY: 500, // Increased to accommodate expense amounts
                          barTouchData: BarTouchData(
                            enabled: true,
                            touchTooltipData: BarTouchTooltipData(
                              tooltipBgColor: Colors.black87,
                              getTooltipItem:
                                  (group, groupIndex, rod, rodIndex) {
                                    return BarTooltipItem(
                                      '\$${rod.toY.round()}',
                                      const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                            ),
                          ),
                          titlesData: FlTitlesData(
                            show: true,
                            rightTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: false,
                              ), // Hide left titles since we have fixed labels
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                getTitlesWidget: (value, meta) {
                                  // Show dates 1-31 for the month
                                  final dates = List.generate(
                                    31,
                                    (index) => '${index + 1}',
                                  );
                                  if (value.toInt() < dates.length) {
                                    // Show all dates since we have horizontal scrolling
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 8.0),
                                      child: Text(
                                        dates[value.toInt()],
                                        style: TextStyle(
                                          color: AppTheme.textSecondary,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    );
                                  }
                                  return const Text('');
                                },
                              ),
                            ),
                          ),
                          borderData: FlBorderData(
                            show: true,
                            border: Border(
                              bottom: BorderSide(
                                color: Colors.grey.shade300,
                                width: 1,
                              ),
                            ),
                          ),
                          barGroups: _generateMonthlyExpenseData(),
                          gridData: FlGridData(
                            show: true,
                            drawHorizontalLine: true,
                            drawVerticalLine: false,
                            horizontalInterval: 100,
                            getDrawingHorizontalLine: (value) {
                              return FlLine(
                                color: Colors.grey.shade200,
                                strokeWidth: 1,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(child: _buildStatCard('Day', '\$52', AppTheme.secondaryGreen)),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard('Week', '\$403', AppTheme.secondaryBlue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard('Month', '\$1,612', AppTheme.secondaryRed),
        ),
      ],
    );
  }

  Widget _buildStatCard(String period, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            period,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Expense Categories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),

        _buildCategoryItem(
          icon: '👕',
          title: 'Shopping',
          paymentMethod: 'Cash',
          amount: '\$498.50',
          percentage: '32%',
          color: AppTheme.secondaryGreen,
        ),

        const SizedBox(height: 12),

        _buildCategoryItem(
          icon: '🎁',
          title: 'Gifts',
          paymentMethod: 'Cash · Card',
          amount: '\$344.45',
          percentage: '21%',
          color: AppTheme.secondaryRed,
        ),

        const SizedBox(height: 12),

        _buildCategoryItem(
          icon: '🍕',
          title: 'Food',
          paymentMethod: 'Cash',
          amount: '\$230.50',
          percentage: '12%',
          color: AppTheme.secondaryBlue,
        ),
      ],
    );
  }

  Widget _buildCategoryItem({
    required String icon,
    required String title,
    required String paymentMethod,
    required String amount,
    required String percentage,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Category Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 24)),
          ),

          const SizedBox(width: 16),

          // Category Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                Text(
                  paymentMethod,
                  style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),

          // Amount and Percentage
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              Text(
                percentage,
                style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
