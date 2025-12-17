
import 'package:flutter/material.dart';
import '../../models/expense.dart';
import 'expense_item.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  final void Function(int index) onRemoveExpense;

  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  @override
  Widget build(BuildContext context) {

    // If list is empty, show a message
    
    if (expenses.isEmpty) {
      return const Center(
        child: Text(
          'No expenses found. Start adding some!',
          style: TextStyle(
            fontSize: 18,
            color: Colors.blueGrey,
          ),
        ),
      );
    }

    // list view when we have expenses

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];

        return Dismissible(
          key: ValueKey(expense.id),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            margin: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            child: const Icon(
              Icons.delete,
              color: Colors.white,
              size: 30,
            ),
          ),
          onDismissed: (direction) {
            onRemoveExpense(index);
          },
          child: ExpenseItem(expense: expense),
        );
      },
    );
  }
}