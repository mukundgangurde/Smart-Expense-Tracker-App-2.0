import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';
import '../services/hive_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/balance_card_widget.dart';
import '../widgets/transaction_item_widget.dart';
import '../widgets/empty_state_widget.dart';

class TransactionListScreen extends StatefulWidget {
  const TransactionListScreen({Key? key}) : super(key: key);

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  TransactionFilter _typeFilter = TransactionFilter.all;
  DateFilter _dateFilter = DateFilter.all;
  String? _categoryFilter;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveService.box.listenable(),
        builder: (context, Box<Transaction> box, _) {
          if (HiveService.isEmpty()) {
            return EmptyStateWidget(
              message: 'No transactions yet',
              subMessage: 'Start tracking your income and expenses',
              icon: Icons.receipt_long_outlined,
            );
          }

          final balance = HiveService.getBalance(dateFilter: _dateFilter);
          final transactions = HiveService.getFilteredTransactions(
            typeFilter: _typeFilter,
            dateFilter: _dateFilter,
            category: _categoryFilter,
          );

          return Column(
            children: [
              // Balance Card
              Padding(
                padding: const EdgeInsets.all(16),
                child: BalanceCardWidget(balance: balance),
              ),

              // Type Filter Toggle
              _buildTypeFilterToggle(),

              // Active filters display
              if (_dateFilter != DateFilter.all || _categoryFilter != null)
                _buildActiveFilters(),

              // Transaction List
              Expanded(
                child: transactions.isEmpty
                    ? EmptyStateWidget(
                        message: 'No transactions found',
                        subMessage: 'Try adjusting your filters',
                        icon: Icons.search_off,
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: transactions.length,
                        itemBuilder: (context, index) {
                          final transaction = transactions[index];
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
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTypeFilterToggle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildFilterButton(
            'All',
            TransactionFilter.all,
            Icons.list,
          ),
          _buildFilterButton(
            'Income',
            TransactionFilter.income,
            Icons.arrow_upward,
          ),
          _buildFilterButton(
            'Expense',
            TransactionFilter.expense,
            Icons.arrow_downward,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String label, TransactionFilter filter, IconData icon) {
    final isSelected = _typeFilter == filter;
    Color? color;

    if (isSelected) {
      if (filter == TransactionFilter.income) {
        color = AppConstants.incomeColor;
      } else if (filter == TransactionFilter.expense) {
        color = AppConstants.expenseColor;
      } else {
        color = Theme.of(context).primaryColor;
      }
    }

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _typeFilter = filter;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.white : Colors.black54,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActiveFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 8,
        children: [
          if (_dateFilter != DateFilter.all)
            Chip(
              label: Text(dateFilterLabels[_dateFilter]!),
              onDeleted: () {
                setState(() {
                  _dateFilter = DateFilter.all;
                });
              },
              deleteIcon: const Icon(Icons.close, size: 16),
            ),
          if (_categoryFilter != null)
            Chip(
              label: Text(_categoryFilter!),
              onDeleted: () {
                setState(() {
                  _categoryFilter = null;
                });
              },
              deleteIcon: const Icon(Icons.close, size: 16),
            ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Filter Transactions',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Date Filter
                  const Text(
                    'By Date',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: DateFilter.values
                        .where((f) => f != DateFilter.custom)
                        .map((filter) {
                      final isSelected = _dateFilter == filter;
                      return ChoiceChip(
                        label: Text(dateFilterLabels[filter]!),
                        selected: isSelected,
                        onSelected: (selected) {
                          setModalState(() {
                            _dateFilter = selected ? filter : DateFilter.all;
                          });
                          setState(() {
                            _dateFilter = selected ? filter : DateFilter.all;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Category Filter (based on current type filter)
                  const Text(
                    'By Category',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: _getCategoriesForCurrentFilter().map((category) {
                        final isSelected = _categoryFilter == category;
                        return GestureDetector(
                          onTap: () {
                            setModalState(() {
                              _categoryFilter = isSelected ? null : category;
                            });
                            setState(() {
                              _categoryFilter = isSelected ? null : category;
                            });
                          },
                          child: Container(
                            width: 80,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Theme.of(context).primaryColor.withOpacity(0.2)
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? Theme.of(context).primaryColor
                                    : Colors.grey[300]!,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _getCategoryIcon(category),
                                  size: 32,
                                  color: isSelected
                                      ? Theme.of(context).primaryColor
                                      : Colors.grey[600],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  category,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Clear and Close buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _dateFilter = DateFilter.all;
                              _categoryFilter = null;
                            });
                            Navigator.pop(context);
                          },
                          child: const Text('Clear Filters'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  List<String> _getCategoriesForCurrentFilter() {
    if (_typeFilter == TransactionFilter.income) {
      return AppConstants.getCategoryNames(TransactionType.income);
    } else if (_typeFilter == TransactionFilter.expense) {
      return AppConstants.getCategoryNames(TransactionType.expense);
    } else {
      // For "All", show both income and expense categories
      return [
        ...AppConstants.getCategoryNames(TransactionType.income),
        ...AppConstants.getCategoryNames(TransactionType.expense),
      ];
    }
  }

  IconData _getCategoryIcon(String categoryName) {
    try {
      // Try expense categories first
      return AppConstants.getCategoryByName(
        categoryName,
        TransactionType.expense,
      ).icon;
    } catch (e) {
      // If not found, try income categories
      return AppConstants.getCategoryByName(
        categoryName,
        TransactionType.income,
      ).icon;
    }
  }
}