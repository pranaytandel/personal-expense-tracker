import 'dart:developer';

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

  @override
  Widget build(BuildContext context) {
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
          : Column(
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

                const Divider(),
                // EXPENSES LIST
                Expanded(
                  child: provider.expense.isEmpty
                      ? const Center(child: Text('NO Expenses Found'))
                      : ListView.builder(
                          itemCount: provider.expense.length,
                          itemBuilder: (context, index) {
                            final Expense expense = provider.expense[index];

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
                ),
              ],
            ),
    );
  }
}
