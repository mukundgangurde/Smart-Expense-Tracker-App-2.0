import 'package:flutter/material.dart';
import 'transaction_model.dart';

class Category {
  final String name;
  final IconData icon;
  final Color color;
  final TransactionType? type; // null means both income and expense

  const Category({
    required this.name,
    required this.icon,
    required this.color,
    this.type,
  });

  // Check if category is for income
  bool get isIncomeCategory => type == TransactionType.income || type == null;

  // Check if category is for expense
  bool get isExpenseCategory => type == TransactionType.expense || type == null;
}