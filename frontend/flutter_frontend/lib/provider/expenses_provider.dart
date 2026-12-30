import 'package:flutter/foundation.dart';
import 'package:flutter_frontend/models/expnse_model.dart';
import 'package:flutter_frontend/services/expense_service.dart';
import 'package:material_ui/material_ui.dart';

class ExpensesProvider extends ChangeNotifier {
  // date filtering
  String selectedDateFilter = 'All Dates';
  DateTime? selectedCustomDate;

  final ExpenseService _service = ExpenseService();

  List<Expense> _expenses = [];
  List<Expense> get expense => _expenses;

  bool _isLoding = false;
  bool get isLoading => _isLoding;

  Future<void> fetchExpense() async {
    _isLoding = true;
    notifyListeners();
    try {
      final response = await _service.getExpenses();
      // Store API response in the expenses list
      _expenses = response;

      debugPrint('Expenses fetched: ${_expenses.length}');
    } catch (e) {
      debugPrint('Error fetching response $e');
    }

    _isLoding = false;
    notifyListeners();
  }

  // post Method
  Future<void> addExpenses({
    required String title,
    required double amount,
    required String category,
    required String date,
    String? desription,
  }) async {
    try {
      await _service.addExpenses(
        title: title,
        amount: amount,
        Category: category,
        date: date,
        description: desription,
      );
      await fetchExpense();
    } catch (e) {
      debugPrint('Error adding expenses : $e');
      rethrow;
    }
  }

  // Update Method
  Future<void> updateExpenses({
    required int id,
    required String title,
    required double amount,
    required String category,
    required String date,
    String? description,
  }) async {
    try {
      await _service.UpdeateExpeneses(
        id: id,
        title: title,
        amount: amount,
        category: category,
        date: date,
      );
      await fetchExpense();
    } catch (e) {
      debugPrint('Error update Expenses : $e');
      rethrow;
    }
  }

  // delete Method
  Future<void> DeleteExpenses({required int id}) async {
    try {
      await _service.DeleteExpenses(id: id);
      await fetchExpense();
    } catch (e) {
      debugPrint('Erros Delete Expenses : $e');
      rethrow;
    }
  }

  // total expnses
  double get totalExpnses {
    return _expenses.fold(0.0, (total, expnses) => total + expnses.amount);
  }

  int get totalTransaction {
    return _expenses.length;
  }

  double get highExpenses {
    if (expense.isEmpty) {
      return 0.0;
    }
    return _expenses
        .map((expense) => expense.amount)
        .reduce((a, b) => a > b ? a : b);
  }

  // categor-wise provider calculations
  Map<String, double> get categoryExpenses {
    Map<String, double> result = {};

    for (var expense in _expenses) {
      result[expense.category] =
          (result[expense.category] ?? 0) + expense.amount;
    }
    return result;
  }

  // percentage track
  double categoryPercentage(double, amount) {
    if (totalExpnses == 0) {
      return 0;
    }
    return (amount / totalExpnses) * 100;
  }

  // category wise provider
  String selectCategory = 'All Categories';
  List<Expense> get filterExpenses {
    if (selectCategory == 'All Categories') {
      return _expenses;
    }

    return _expenses.where((expense) {
      return expense.category.trim().toLowerCase() ==
          selectCategory.trim().toLowerCase();
    }).toList();
  }

  void filterByCategory(String category) {
    selectCategory = category;
    notifyListeners();
  }

  // Date filtering
  List<Expense> get dateFilteredExpenses {
    final now = DateTime.now();

    if (selectedDateFilter == 'Today') {
      return filterExpenses.where((expense) {
        final expenseDate = DateTime.parse(expense.date);
        return expenseDate.year == now.year &&
            expenseDate.month == now.month &&
            expenseDate.day == now.day;
      }).toList();
    }

    if (selectedDateFilter == 'This Month') {
      return filterExpenses.where((expense) {
        final expenseDate = DateTime.parse(expense.date);
        return isSameMonth(expenseDate, now);
      }).toList();
    }
    if (selectedDateFilter == 'Custom Date' && selectedCustomDate != null) {
      return filterExpenses.where((expense) {
        final expenseDate = DateTime.parse(expense.date);

        return expenseDate.year == selectedCustomDate!.year &&
            expenseDate.month == selectedCustomDate!.month &&
            expenseDate.day == selectedCustomDate!.day;
      }).toList();
    }
    return filterExpenses;
  }

  bool isSameMonth(DateTime expenseDate, DateTime now) {
    return expenseDate.year == now.year && expenseDate.month == now.month;
  }

  void changeDateFilter(String filter) {
    selectedDateFilter = filter;
    notifyListeners();
  }

  // add custome date
  void setCustomeDateFilter(DateTime date) {
    selectedCustomDate = date;
    selectedDateFilter = 'Custom Date';
    notifyListeners();
  }
}
