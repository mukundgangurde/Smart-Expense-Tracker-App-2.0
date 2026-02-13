import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/transaction_model.dart';
import '../utils/constants.dart';

class CategoryIconWidget extends StatelessWidget {
  final String categoryName;
  final TransactionType type;
  final double size;

  const CategoryIconWidget({
    Key? key,
    required this.categoryName,
    required this.type,
    this.size = 40,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final category = AppConstants.getCategoryByName(categoryName, type);

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: category.color.withOpacity(0.2),
      child: Icon(
        category.icon,
        color: category.color,
        size: size * 0.6,
      ),
    );
  }
}