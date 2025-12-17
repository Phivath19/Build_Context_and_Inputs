
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {

  // Controllers for text fields
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  // State for dropdown category 

  Category _selectedCategory = Category.values[0];

  // State for date picker 
  DateTime? _selectedDate;

  // Date formatter for display
  final _dateFormatter = DateFormat.yMMMd(); // ex: "Nov 27, 2024"

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  //  Show date picker when calendar icon is tapped
  void _showDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1); // 1 year ago
    final lastDate = now; 

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;  // If user picked a date (didn't cancel), update the state
      });
    }
  }

  void onCreate() {
    // Get values from form
    String title = _titleController.text;
    double amount = double.tryParse(_amountController.text) ?? 0;
    Category category = _selectedCategory;

    //  Use selected date, or default to now
    DateTime date = _selectedDate ?? DateTime.now();

    // Create the expense
    Expense newExpense = Expense(
      title: title,
      amount: amount,
      date: date,
      category: category,
    );

    // Return the expense and close the modal
    Navigator.pop(context, newExpense);
  }

  void onCancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title TextField
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(label: Text("Title")),
            maxLength: 50,
          ),

          // Amount TextField
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: const InputDecoration(
              label: Text("Amount"),
              prefixText: "\$",
            ),
            maxLength: 50,
          ),

          const SizedBox(height: 10),

          //  Date Picker Row
          Row(
            children: [
              // Display selected date or "No date selected"
              Text(
                _selectedDate == null
                    ? 'No date selected'
                    : _dateFormatter.format(_selectedDate!),
                style: const TextStyle(fontSize: 16),
              ),
              IconButton(
                onPressed: _showDatePicker,
                icon: const Icon(Icons.calendar_month),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Category Dropdown (with UPPERCASE text)
          DropdownButtonFormField<Category>(
            initialValue: _selectedCategory,
            decoration: const InputDecoration(
              label: Text("Category"),
              border: OutlineInputBorder(),
            ),
            items: Category.values
                .map(
                  (category) => DropdownMenuItem(
                    value: category,
                    child: Row(
                      children: [
                        
                        //  Display category name in UPPERCASE
                        Text(category.name.toUpperCase()),
                        const SizedBox(width: 8),
                        Icon(
                          category == Category.food
                              ? Icons.fastfood
                              : category == Category.leisure
                                  ? Icons.movie
                                  : category == Category.travel
                                      ? Icons.flight
                                      : Icons.work,
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
            onChanged: (Category? value) {
              if (value != null) {
                setState(() {
                  _selectedCategory = value;
                });
              }
            },
          ),

          const SizedBox(height: 20),

          // Buttons Row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: onCancel,
                child: const Text("Cancel"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: onCreate,
                child: const Text("Save Expense"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}