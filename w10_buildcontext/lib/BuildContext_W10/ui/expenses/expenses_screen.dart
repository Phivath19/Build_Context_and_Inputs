
import 'package:flutter/material.dart';
import 'expense_list.dart';
import '../../models/expense.dart';
import 'expense_form.dart';
import 'expense_item.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() {
    return _ExpensesScreenState();
  }
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _expenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];

  // Show form and add new expense
  void onAddClicked(BuildContext context) async {
    final Expense? newExpense = await showModalBottomSheet<Expense>(
      isScrollControlled: true, // Allow form to take more space
      context: context,
      builder: (c) => const ExpenseForm(),
    );

    if (newExpense != null) {
      setState(() {
        _expenses.add(newExpense);
      });
    }
  }

  //  Remove expense and show Snack Bar with Undo
  void _removeExpense(int index) {

    final removedExpense = _expenses[index];      // Save the expense before removing (for undo)

    setState(() {
      _expenses.removeAt(index);  // Remove from the list
    });

    // Clear any existing snack bars first
    ScaffoldMessenger.of(context).clearSnackBars();


    // Show snack bar with Undo action
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense deleted.'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _expenses.insert(index, removedExpense);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => onAddClicked(context),
            icon: const Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
      ),
      body: ExpenseList(
        expenses: _expenses,
        onRemoveExpense: _removeExpense,
      ),
    );
  }
}



