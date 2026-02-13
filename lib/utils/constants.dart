import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/transaction_model.dart';

// App constants
class AppConstants {
  // App Info
  static const String appName = 'Expense Tracker Pro';
  static const String appVersion = '1.0.0';
  
  // Colors
  static const Color incomeColor = Colors.green;
  static const Color expenseColor = Colors.red;
  static const Color primaryColor = Colors.blue;
  
  // Expense Categories
  static const List<Category> expenseCategories = [
    Category(
      name: 'Food',
      icon: Icons.restaurant,
      color: Colors.orange,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Transport',
      icon: Icons.directions_car,
      color: Colors.blue,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Shopping',
      icon: Icons.shopping_bag,
      color: Colors.purple,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Entertainment',
      icon: Icons.movie,
      color: Colors.pink,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Bills',
      icon: Icons.receipt_long,
      color: Colors.red,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Health',
      icon: Icons.local_hospital,
      color: Colors.teal,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Education',
      icon: Icons.school,
      color: Colors.indigo,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Rent',
      icon: Icons.home,
      color: Colors.brown,
      type: TransactionType.expense,
    ),
    Category(
      name: 'Other',
      icon: Icons.more_horiz,
      color: Colors.grey,
      type: TransactionType.expense,
    ),
  ];
  
  // Income Categories
  static const List<Category> incomeCategories = [
    Category(
      name: 'Salary',
      icon: Icons.payments,
      color: Colors.green,
      type: TransactionType.income,
    ),
    Category(
      name: 'Business',
      icon: Icons.business_center,
      color: Colors.lightGreen,
      type: TransactionType.income,
    ),
    Category(
      name: 'Freelance',
      icon: Icons.work,
      color: Colors.lime,
      type: TransactionType.income,
    ),
    Category(
      name: 'Investment',
      icon: Icons.trending_up,
      color: Colors.greenAccent,
      type: TransactionType.income,
    ),
    Category(
      name: 'Gift',
      icon: Icons.card_giftcard,
      color: Colors.lightGreenAccent,
      type: TransactionType.income,
    ),
    Category(
      name: 'Other',
      icon: Icons.more_horiz,
      color: Colors.grey,
      type: TransactionType.income,
    ),
  ];
  
  // Payment Modes
  static const List<String> paymentModes = [
    'Cash',
    'Credit Card',
    'Debit Card',
    'UPI',
    'Net Banking',
    'Wallet',
    'Other',
  ];
  
  // Get category by name and type
  static Category getCategoryByName(String name, TransactionType type) {
    final categories = type == TransactionType.income 
        ? incomeCategories 
        : expenseCategories;
    
    return categories.firstWhere(
      (cat) => cat.name == name,
      orElse: () => categories.last, // Default to 'Other'
    );
  }
  
  // Get all categories for a type
  static List<Category> getCategoriesForType(TransactionType type) {
    return type == TransactionType.income 
        ? incomeCategories 
        : expenseCategories;
  }
  
  // Get category names for dropdown
  static List<String> getCategoryNames(TransactionType type) {
    return getCategoriesForType(type).map((c) => c.name).toList();
  }
}

// Date Filter Enum
enum DateFilter {
  all,
  today,
  yesterday,
  last7Days,
  thisMonth,
  custom,
}

// Date filter labels
const Map<DateFilter, String> dateFilterLabels = {
  DateFilter.all: 'All Time',
  DateFilter.today: 'Today',
  DateFilter.yesterday: 'Yesterday',
  DateFilter.last7Days: 'Last 7 Days',
  DateFilter.thisMonth: 'This Month',
  DateFilter.custom: 'Custom Range',
};

// Transaction filter enum
enum TransactionFilter {
  all,
  income,
  expense,
}

// Transaction filter labels
const Map<TransactionFilter, String> transactionFilterLabels = {
  TransactionFilter.all: 'All',
  TransactionFilter.income: 'Income',
  TransactionFilter.expense: 'Expense',
};