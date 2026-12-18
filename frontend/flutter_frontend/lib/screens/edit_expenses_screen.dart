import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_frontend/models/expnse_model.dart';
import 'package:flutter_frontend/provider/expenses_provider.dart';
import 'package:provider/provider.dart';

class MyeditExpenses extends StatefulWidget {
  final Expense expense;

  const MyeditExpenses({super.key, required this.expense});

  @override
  State<MyeditExpenses> createState() => _MyeditExpensesState();
}

class _MyeditExpensesState extends State<MyeditExpenses> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();

    titleController.text = widget.expense.title;
    amountController.text = widget.expense.amount.toString();
    categoryController.text = widget.expense.category;
    dateController.text = widget.expense.date;
    descriptionController.text = widget.expense.description ?? '';
  }

  // update function
  Future<void> updateExpenses() async {
    final amount = double.tryParse(amountController.text.trim());
    if (titleController.text.trim().isEmpty ||
        amount == null ||
        amount <= 0 ||
        categoryController.text.trim().isEmpty ||
        dateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter all requrired fill correctly'),
        ),
      );
      return;
    }
    try {
      await Provider.of<ExpensesProvider>(
        context,
        listen: false,
      ).updateExpenses(
        id: widget.expense.id,
        title: titleController.text.trim(),
        amount: amount,
        category: categoryController.text.trim(),
        date: dateController.text.trim(),
        description: descriptionController.text.trim().isEmpty
            ? null
            : descriptionController.text.trim(),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Expenses Update Successfully')),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to Update Expenses : $e')));
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    categoryController.dispose();
    dateController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Expenses')),
      body: Column(
        children: [
          TextFormField(
            controller: titleController,
            decoration: InputDecoration(
              labelText: 'Expenses Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Amount',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),
          TextFormField(
            controller: categoryController,
            decoration: InputDecoration(
              labelText: 'Category',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),
          TextFormField(
            onTap: () async {
              final DateTime? pickDate = await showDatePicker(
                context: context,
                initialDate:
                    DateTime.tryParse(dateController.text) ?? DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );

              if (pickDate != null) {
                dateController.text =
                    '${pickDate.year}-${pickDate.month.toString().padLeft(2, '0')}-${pickDate.day.toString().padLeft(2, '0')}';
              }
            },
            controller: dateController,
            readOnly: true,
            decoration: InputDecoration(
              labelText: 'Date',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.calendar_month),
            ),
          ),

          const SizedBox(height: 16),
          TextFormField(
            controller: descriptionController,
            maxLength: 3,
            decoration: InputDecoration(
              labelText: 'Description',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                updateExpenses();
              },
              child: Text('Update Expenses'),
            ),
          ),
        ],
      ),
    );
  }
}
