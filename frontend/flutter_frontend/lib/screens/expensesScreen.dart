import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_frontend/models/expnse_model.dart';
import 'package:flutter_frontend/provider/expenses_provider.dart';
import 'package:flutter_frontend/screens/add_expenses_screen.dart';
import 'package:flutter_frontend/screens/edit_expenses_screen.dart';
import 'package:provider/provider.dart';

class MyExpensesScreen extends StatefulWidget {
  const MyExpensesScreen({super.key});

  @override
  State<MyExpensesScreen> createState() => _MyExpensesScreenState();
}

class _MyExpensesScreenState extends State<MyExpensesScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<ExpensesProvider>(context, listen: false).fetchExpense();
    });
  }

  //getCategory icons
  IconData getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant;

      case 'travel':
        return Icons.travel_explore;

      case 'shopping':
        return Icons.shopping_bag;

      case 'bills':
        return Icons.receipt_long;

      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    // provider
    final provider = Provider.of<ExpensesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ALL EXPENSES'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyAddExpenses()),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // DASHBORAD CARDS
                  // total expenses
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.account_balance_wallet),
                      title: const Text('Total Expenses'),
                      trailing: Text(
                        '₹${provider.totalExpnses.toStringAsFixed(2)}',
                      ),
                    ),
                  ),

                  // total transaction
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.receipt_long),
                      title: const Text('Total Transactions'),
                      trailing: Text('${provider.totalTransaction}'),
                    ),
                  ),

                  // high expenses
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.trending_up),
                      title: const Text('High Expenses'),
                      trailing: Text(
                        '₹${provider.highExpenses.toStringAsFixed(2)}',
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: const Text(
                      'Category-Wise Expenese',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ...provider.categoryExpenses.entries.map((enter) {
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Icon(getCategoryIcon(enter.key)),
                              title: Text(enter.key),
                              subtitle: Text(
                                '${provider.categoryPercentage(enter.value, provider.totalExpnses).toStringAsFixed(2)}%',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              trailing: Text(
                                '${enter.value.toStringAsFixed(2)}',
                              ),
                            ),
                            LinearProgressIndicator(
                              value:
                                  provider.categoryPercentage(
                                    enter.value,
                                    provider.totalExpnses,
                                  ) /
                                  100,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const Divider(),
                  // dropdown for datefilter
                  DropdownButton<String>(
                    value: provider.selectedDateFilter,
                    isExpanded: true,
                    items: ['All Dates', 'Today', 'This Month', 'Custom Date']
                        .map((filter) {
                          return DropdownMenuItem<String>(
                            value: filter,
                            child: Text(filter),
                          );
                        })
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        provider.changeDateFilter(value);
                      }
                    },
                  ),
                  if (provider.selectedDateFilter == 'Custom Date')
                    ElevatedButton(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now(),
                        );
                        if (pickedDate != null) {
                          provider.setCustomeDateFilter(pickedDate);
                        }
                      },
                      child: const Text('Selected Date'),
                    ),
                  // for Category
                  DropdownButton<String>(
                    value: provider.selectCategory,
                    isExpanded: true,
                    items:
                        [
                          'All Categories',
                          'Food',
                          'Watch',
                          'Travel',
                          'Shopping',
                          'Bills',
                        ].map((Category) {
                          return DropdownMenuItem<String>(
                            value: Category,
                            child: Text(Category),
                          );
                        }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        provider.filterByCategory(value);
                      }
                    },
                  ),
                  // EXPENSES LIST
                  provider.dateFilteredExpenses.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text('NO Expenses Found'),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.dateFilteredExpenses.length,
                          itemBuilder: (context, index) {
                            final Expense expense =
                                provider.dateFilteredExpenses[index];

                            return ListTile(
                              title: Text(expense.title),
                              subtitle: Text(
                                '${expense.category} • ${expense.date}',
                              ),
                              trailing: Text('₹${expense.amount}'),
                              leading: ElevatedButton(
                                // delete expenses
                                onPressed: () async {
                                  final confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Delete Expenses'),
                                      content: const Text(
                                        'Are You Sure you want to delete this Expenses?',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context, false);
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context, true);
                                          },
                                          child: Text('Delete'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (confirm == true) {
                                    Provider.of<ExpensesProvider>(
                                      context,
                                      listen: false,
                                    ).DeleteExpenses(id: expense.id);
                                  }
                                  ;
                                },
                                child: Text('delete'),
                              ),

                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        MyeditExpenses(expense: expense),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ],
              ),
            ),
    );
  }
}
