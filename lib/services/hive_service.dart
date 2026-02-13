import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/transaction_model.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';

class HiveService {
  static const String _boxName = 'transactions';
  static Box<Transaction>? _box;

  // Initialize Hive box
  static Future<void> init() async {
    _box = await Hive.openBox<Transaction>(_boxName);
  }

  // Get the box instance
  static Box<Transaction> get box {
    if (_box == null || !_box!.isOpen) {
      throw Exception('Hive box not initialized. Call HiveService.init() first.');
    }
    return _box!;
  }

  // Add a new transaction
  static Future<void> addTransaction(Transaction transaction) async {
    await box.add(transaction);
  }

  // Get all transactions
  static List<Transaction> getAllTransactions() {
    return box.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Most recent first
  }

  // Get transactions by type
  static List<Transaction> getTransactionsByType(TransactionType type) {
    return box.values
        .where((t) => t.type == type)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // Get filtered transactions
  static List<Transaction> getFilteredTransactions({
    TransactionFilter typeFilter = TransactionFilter.all,
    DateFilter dateFilter = DateFilter.all,
    DateTimeRange? customRange,
    String? category,
  }) {
    var transactions = box.values.toList();

    // Filter by type
    if (typeFilter == TransactionFilter.income) {
      transactions = transactions.where((t) => t.isIncome).toList();
    } else if (typeFilter == TransactionFilter.expense) {
      transactions = transactions.where((t) => t.isExpense).toList();
    }

    // Filter by date
    if (dateFilter != DateFilter.all) {
      final range = dateFilter == DateFilter.custom && customRange != null
          ? customRange
          : Helpers.getDateRangeForFilter(dateFilter);

      transactions = transactions.where((t) {
        return Helpers.isDateInRange(t.date, range);
      }).toList();
    }

    // Filter by category
    if (category != null && category.isNotEmpty) {
      transactions = transactions.where((t) => t.category == category).toList();
    }

    // Sort by date (most recent first)
    transactions.sort((a, b) => b.date.compareTo(a.date));

    return transactions;
  }

  // Get balance (income - expense)
  static double getBalance({
    DateFilter dateFilter = DateFilter.all,
    DateTimeRange? customRange,
  }) {
    final transactions = getFilteredTransactions(
      dateFilter: dateFilter,
      customRange: customRange,
    );

    double income = 0;
    double expense = 0;

    for (var transaction in transactions) {
      if (transaction.isIncome) {
        income += transaction.amount;
      } else {
        expense += transaction.amount;
      }
    }

    return income - expense;
  }

  // Get total income
  static double getTotalIncome({
    DateFilter dateFilter = DateFilter.all,
    DateTimeRange? customRange,
  }) {
    final transactions = getFilteredTransactions(
      typeFilter: TransactionFilter.income,
      dateFilter: dateFilter,
      customRange: customRange,
    );

    return transactions.fold(0.0, (sum, t) => sum + t.amount);
  }

  // Get total expense
  static double getTotalExpense({
    DateFilter dateFilter = DateFilter.all,
    DateTimeRange? customRange,
  }) {
    final transactions = getFilteredTransactions(
      typeFilter: TransactionFilter.expense,
      dateFilter: dateFilter,
      customRange: customRange,
    );

    return transactions.fold(0.0, (sum, t) => sum + t.amount);
  }

  // Get category-wise expense totals
  static Map<String, double> getCategoryExpenseTotals({
    DateFilter dateFilter = DateFilter.all,
    DateTimeRange? customRange,
  }) {
    final expenses = getFilteredTransactions(
      typeFilter: TransactionFilter.expense,
      dateFilter: dateFilter,
      customRange: customRange,
    );

    final Map<String, double> categoryTotals = {};

    for (var expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0.0) + expense.amount;
    }

    return categoryTotals;
  }

  // Get monthly expense data for current year
  static Map<int, double> getMonthlyExpenseData(int year) {
    final expenses = getTransactionsByType(TransactionType.expense);

    final Map<int, double> monthlyData = {};

    // Initialize all months to 0
    for (int month = 1; month <= 12; month++) {
      monthlyData[month] = 0.0;
    }

    // Calculate expenses for each month
    for (var expense in expenses) {
      if (expense.date.year == year) {
        final month = expense.date.month;
        monthlyData[month] = (monthlyData[month] ?? 0.0) + expense.amount;
      }
    }

    return monthlyData;
  }

  // Get recent transactions (limit)
  static List<Transaction> getRecentTransactions({int limit = 10}) {
    final transactions = getAllTransactions();
    return transactions.take(limit).toList();
  }

  // Update a transaction
  static Future<void> updateTransaction(int index, Transaction transaction) async {
    await box.putAt(index, transaction);
  }

  // Delete a transaction
  static Future<void> deleteTransaction(int index) async {
    await box.deleteAt(index);
  }

  // Delete transaction by key
  static Future<void> deleteTransactionByKey(dynamic key) async {
    await box.delete(key);
  }

  // Get transaction by index
  static Transaction? getTransactionAt(int index) {
    if (index >= 0 && index < box.length) {
      return box.getAt(index);
    }
    return null;
  }

  // Clear all transactions
  static Future<void> clearAll() async {
    await box.clear();
  }

  // Get count of transactions
  static int getTransactionCount() {
    return box.length;
  }

  // Check if box is empty
  static bool isEmpty() {
    return box.isEmpty;
  }

  // Get category-wise dashboard data (for home screen)
  static Map<String, double> getCategoryDashboard() {
    // Get all expenses without date filter for dashboard
    final expenses = getTransactionsByType(TransactionType.expense);

    final Map<String, double> categoryTotals = {};

    for (var expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0.0) + expense.amount;
    }

    return categoryTotals;
  }
}