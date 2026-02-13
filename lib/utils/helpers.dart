import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'constants.dart';

class Helpers {
  // Currency formatter for Indian Rupee
  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }
  
  // Format currency without symbol
  static String formatAmount(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '',
      decimalDigits: 2,
    );
    return formatter.format(amount).trim();
  }
  
  // Date formatters
  static String formatDate(DateTime date) {
    return DateFormat('d MMM yyyy').format(date);
  }
  
  static String formatDateLong(DateTime date) {
    return DateFormat('EEEE, d MMMM yyyy').format(date);
  }
  
  static String formatMonth(DateTime date) {
    return DateFormat('MMM yyyy').format(date);
  }
  
  static String formatMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy').format(date);
  }
  
  // Get date range for filters
  static DateTimeRange getDateRangeForFilter(DateFilter filter) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    switch (filter) {
      case DateFilter.today:
        return DateTimeRange(
          start: today,
          end: today.add(const Duration(days: 1)),
        );
        
      case DateFilter.yesterday:
        final yesterday = today.subtract(const Duration(days: 1));
        return DateTimeRange(
          start: yesterday,
          end: today,
        );
        
      case DateFilter.last7Days:
        final weekAgo = today.subtract(const Duration(days: 7));
        return DateTimeRange(
          start: weekAgo,
          end: today.add(const Duration(days: 1)),
        );
        
      case DateFilter.thisMonth:
        final firstDay = DateTime(now.year, now.month, 1);
        final lastDay = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
        return DateTimeRange(
          start: firstDay,
          end: lastDay,
        );
        
      case DateFilter.all:
      case DateFilter.custom:
      default:
        // Return a very wide range for "all"
        return DateTimeRange(
          start: DateTime(2000, 1, 1),
          end: DateTime(2100, 12, 31),
        );
    }
  }
  
  // Check if date is in range
  static bool isDateInRange(DateTime date, DateTimeRange range) {
    return date.isAfter(range.start.subtract(const Duration(seconds: 1))) &&
           date.isBefore(range.end.add(const Duration(seconds: 1)));
  }
  
  // Get month number from date
  static int getMonthNumber(DateTime date) {
    return date.month;
  }
  
  // Get month name
  static String getMonthName(int month) {
    final date = DateTime(2024, month, 1);
    return DateFormat('MMM').format(date);
  }
  
  // Get current year
  static int getCurrentYear() {
    return DateTime.now().year;
  }
  
  // Get months in current year
  static List<int> getMonthsInYear(int year) {
    return List.generate(12, (index) => index + 1);
  }
  
  // Validation helpers
  static bool isValidAmount(String text) {
    if (text.isEmpty) return false;
    final amount = double.tryParse(text);
    return amount != null && amount > 0;
  }
  
  static String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an amount';
    }
    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Please enter a valid number';
    }
    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }
  
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }
}