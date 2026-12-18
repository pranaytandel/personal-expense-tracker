import 'package:flutter/material.dart';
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
          : provider.expense.isEmpty
          ? const Center(child: Text('NO Expenses Found'))
          : ListView.builder(
              itemCount: provider.expense.length,
              itemBuilder: (context, index) {
                final Expense expense = provider.expense[index];

                return ListTile(
                  title: Text(expense.title),
                  subtitle: Text('${expense.category} • ${expense.date}'),
                  trailing: Text('₹${expense.amount}'),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyeditExpenses(expense: expense),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
