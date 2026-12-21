import 'package:material_ui/material_ui.dart';
import 'package:flutter_frontend/provider/expenses_provider.dart';
import 'package:provider/provider.dart';

class MyAddExpenses extends StatefulWidget {
  const MyAddExpenses({super.key});

  @override
  State<MyAddExpenses> createState() => _MyAddExpensesState();
}

class _MyAddExpensesState extends State<MyAddExpenses> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController desciptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    categoryController.dispose();
    dateController.dispose();
    desciptionController.dispose();

    super.dispose();
  }

  /// save expenses
  Future<void> saveExpenses() async {
    // convert amount into double
    final amount = double.tryParse(amountController.text.trim());

    if (titleController.text.trim().isEmpty ||
        amount == null ||
        amount <= 0 ||
        categoryController.text.trim().isEmpty ||
        dateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('please enter all required field correctly')),
      );
      return;
    }
    try {
      await Provider.of<ExpensesProvider>(context, listen: false).addExpenses(
        title: titleController.text.trim(),
        amount: amount,
        category: categoryController.text.trim(),
        date: dateController.text.trim(),
        desription: desciptionController.text.trim().isEmpty
            ? null
            : desciptionController.text.trim(),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Expenses Added Scuessfully')),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to add Expenses $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Expenses')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Expenses Title',
                hintText: 'Enter expenses Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Amount',
                hintText: 'Enter Expenses Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: categoryController,
              decoration: InputDecoration(
                labelText: 'Category',
                hintText: 'Enter Expenses category',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            TextFormField(
              controller: dateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Expenses Date',
                hintText: 'Select Date',
                border: OutlineInputBorder(),
                suffix: Icon(Icons.calendar_month),
              ),
              onTap: () async {
                final DateTime? pickDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2035),
                );
                if (pickDate != null) {
                  dateController.text =
                      '${pickDate.year}-${pickDate.month.toString().padLeft(2, '0')}-${pickDate.day.toString().padLeft(2, '0')}';
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: desciptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: 'Enter Description Details (Optinal)',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // do some work
                  saveExpenses();
                  debugPrint('Save button clicked');
                },
                child: Text('Save Expenses'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
