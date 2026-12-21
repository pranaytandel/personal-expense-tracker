import 'package:material_ui/material_ui.dart';
import 'package:flutter_frontend/provider/expenses_provider.dart';
import 'package:flutter_frontend/screens/expensesScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ExpensesProvider(),
      child: const Myapp(),
    ),
  );
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expenses Tracker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyExpensesScreen(),
    );
  }
}
