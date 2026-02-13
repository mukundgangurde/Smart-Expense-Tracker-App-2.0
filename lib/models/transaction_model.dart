import 'package:hive/hive.dart';

part 'transaction_model.g.dart';

@HiveType(typeId: 0)
enum TransactionType {
  @HiveField(0)
  income,
  
  @HiveField(1)
  expense,
}

@HiveType(typeId: 1)
class Transaction extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  double amount;

  @HiveField(2)
  TransactionType type;

  @HiveField(3)
  String category;

  @HiveField(4)
  DateTime date;

  @HiveField(5)
  String description;

  @HiveField(6)
  String paymentMode;

  Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    required this.description,
    required this.paymentMode,
  });

  // Factory constructor for easy creation
  factory Transaction.create({
    required double amount,
    required TransactionType type,
    required String category,
    required DateTime date,
    required String description,
    required String paymentMode,
  }) {
    return Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: amount,
      type: type,
      category: category,
      date: date,
      description: description,
      paymentMode: paymentMode,
    );
  }

  // Copy with method for updates
  Transaction copyWith({
    String? id,
    double? amount,
    TransactionType? type,
    String? category,
    DateTime? date,
    String? description,
    String? paymentMode,
  }) {
    return Transaction(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      description: description ?? this.description,
      paymentMode: paymentMode ?? this.paymentMode,
    );
  }

  // Check if income
  bool get isIncome => type == TransactionType.income;

  // Check if expense
  bool get isExpense => type == TransactionType.expense;

  @override
  String toString() => 'Transaction(id: $id, amount: $amount, type: $type, category: $category)';
}