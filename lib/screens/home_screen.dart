import 'package:expense_tracker_pro/screens/transaction_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';
import '../services/hive_service.dart';
import '../utils/helpers.dart';
import '../widgets/balance_card_widget.dart';
import '../widgets/pie_chart_widget.dart';
import '../widgets/bar_chart_widget.dart';
import '../widgets/transaction_item_widget.dart';
import '../widgets/empty_state_widget.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onSeeAll;

  const HomeScreen({
    Key? key,
    required this.onSeeAll,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        elevation: 0,
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveService.box.listenable(),
        builder: (context, Box<Transaction> box, _) {
          if (HiveService.isEmpty()) {
            return EmptyStateWidget(
              message: 'No transactions yet',
              subMessage: 'Tap the + button to add your first transaction',
              icon: Icons.account_balance_wallet_outlined,
            );
          }

          final balance = HiveService.getBalance();
          final categoryTotals = HiveService.getCategoryDashboard();
          final totalExpense =
              categoryTotals.values.fold(0.0, (sum, val) => sum + val);
          final monthlyData =
              HiveService.getMonthlyExpenseData(Helpers.getCurrentYear());
          final recentTransactions =
              HiveService.getRecentTransactions(limit: 5);

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Total Balance Card
                  BalanceCardWidget(balance: balance),
                  const SizedBox(height: 24),

                  // Category-wise Dashboard (Pie Chart)
                  const Text(
                    'Expense Dashboard',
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

                  // Monthly Expense Bar Graph
                  const Text(
                    'Monthly Overview',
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

                  // Recent Transaction History
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Recent Transactions',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: onSeeAll,
                        child: const Text('See All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Recent transactions list
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: recentTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = recentTransactions[index];
                      return TransactionItemWidget(
                        transaction: transaction,
                        onDelete: () {
                          final key = transaction.key;
                          if (key != null) {
                            HiveService.box.delete(key);
                          }
                        },
                      );
                    },
                  ),

                  // Extra padding at bottom for FAB
                  const SizedBox(height: 80),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
