import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';
import '../services/hive_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/pie_chart_widget.dart';
import '../widgets/bar_chart_widget.dart';
import '../widgets/empty_state_widget.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  DateFilter _selectedFilter = DateFilter.thisMonth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
        elevation: 0,
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveService.box.listenable(),
        builder: (context, Box<Transaction> box, _) {
          if (HiveService.isEmpty()) {
            return EmptyStateWidget(
              message: 'No data to analyze',
              subMessage: 'Add some transactions to see analytics',
              icon: Icons.bar_chart_outlined,
            );
          }

          final totalIncome = HiveService.getTotalIncome(dateFilter: _selectedFilter);
          final totalExpense = HiveService.getTotalExpense(dateFilter: _selectedFilter);
          final balance = totalIncome - totalExpense;
          final categoryTotals = HiveService.getCategoryExpenseTotals(dateFilter: _selectedFilter);
          final monthlyData = HiveService.getMonthlyExpenseData(Helpers.getCurrentYear());

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Date Filter Dropdown
                  _buildDateFilterDropdown(),
                  const SizedBox(height: 20),

                  // Summary Cards
                  _buildSummaryCards(totalIncome, totalExpense, balance),
                  const SizedBox(height: 24),

                  // Pie Chart
                  const Text(
                    'Expense by Category',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  PieChartWidget(
                    categoryTotals: categoryTotals,
                    totalAmount: totalExpense,
                  ),
                  const SizedBox(height: 24),

                  // Bar Chart
                  const Text(
                    'Monthly Expenses',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  BarChartWidget(
                    monthlyData: monthlyData,
                    year: Helpers.getCurrentYear(),
                  ),
                  const SizedBox(height: 24),

                  // Summary Text
                  _buildSummaryText(totalIncome, totalExpense, categoryTotals),

                  // Extra padding for FAB
                  const SizedBox(height: 80),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDateFilterDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<DateFilter>(
          value: _selectedFilter,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down),
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          items: DateFilter.values
              .where((f) => f != DateFilter.custom)
              .map((DateFilter filter) {
            return DropdownMenuItem<DateFilter>(
              value: filter,
              child: Row(
                children: [
                  Icon(
                    _getFilterIcon(filter),
                    size: 20,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(width: 12),
                  Text(dateFilterLabels[filter]!),
                ],
              ),
            );
          }).toList(),
          onChanged: (DateFilter? newFilter) {
            if (newFilter != null) {
              setState(() {
                _selectedFilter = newFilter;
              });
            }
          },
        ),
      ),
    );
  }

  IconData _getFilterIcon(DateFilter filter) {
    switch (filter) {
      case DateFilter.all:
        return Icons.list;
      case DateFilter.today:
        return Icons.today;
      case DateFilter.yesterday:
        return Icons.calendar_today;
      case DateFilter.last7Days:
        return Icons.date_range;
      case DateFilter.thisMonth:
        return Icons.calendar_month;
      case DateFilter.custom:
        return Icons.event;
    }
  }

  Widget _buildSummaryCards(double income, double expense, double balance) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                'Income',
                income,
                AppConstants.incomeColor,
                Icons.arrow_upward,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                'Expense',
                expense,
                AppConstants.expenseColor,
                Icons.arrow_downward,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildSummaryCard(
          'Balance',
          balance,
          balance >= 0 ? AppConstants.incomeColor : AppConstants.expenseColor,
          balance >= 0 ? Icons.trending_up : Icons.trending_down,
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String label, double amount, Color color, IconData icon) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                Icon(icon, color: Colors.white, size: 24),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              Helpers.formatCurrency(amount),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryText(
    double totalIncome,
    double totalExpense,
    Map<String, double> categoryTotals,
  ) {
    if (categoryTotals.isEmpty) {
      return const SizedBox.shrink();
    }

    // Find highest spending category
    String highestCategory = '';
    double highestAmount = 0;

    categoryTotals.forEach((category, amount) {
      if (amount > highestAmount) {
        highestAmount = amount;
        highestCategory = category;
      }
    });

    final percentage = totalExpense > 0 ? (highestAmount / totalExpense * 100) : 0;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildSummaryRow(
              'Period',
              dateFilterLabels[_selectedFilter]!,
            ),
            const Divider(height: 24),
            _buildSummaryRow(
              'Total Transactions',
              '${HiveService.getFilteredTransactions(dateFilter: _selectedFilter).length}',
            ),
            const Divider(height: 24),
            _buildSummaryRow(
              'Highest Spending',
              highestCategory,
            ),
            const SizedBox(height: 8),
            Text(
              '${Helpers.formatCurrency(highestAmount)} (${percentage.toStringAsFixed(1)}% of total)',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const Divider(height: 24),
            _buildSummaryRow(
              'Savings',
              totalIncome - totalExpense >= 0 ? 'Positive' : 'Negative',
              valueColor: totalIncome - totalExpense >= 0
                  ? AppConstants.incomeColor
                  : AppConstants.expenseColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}