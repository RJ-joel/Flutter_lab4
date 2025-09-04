import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Budget Calculator',
      home: BudgetCalculator(),
    );
  }
}

class BudgetCalculator extends StatefulWidget {
  const BudgetCalculator({super.key});

  @override
  State<BudgetCalculator> createState() => _BudgetCalculatorState();
}

class _BudgetCalculatorState extends State<BudgetCalculator> {
  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _otherController = TextEditingController();

  double? balance;
  String message = "";
  Color msgColor = Colors.black;

  void calculateBalance() {
    double? income = double.tryParse(_incomeController.text);
    double? rent = double.tryParse(_rentController.text);
    double? food = double.tryParse(_foodController.text);
    double? transport = double.tryParse(_transportController.text);
    double? others = double.tryParse(_otherController.text);

    if (income == null || income <= 0) {
      setState(() {
        message = "Please enter a valid positive Monthly Income!";
        msgColor = Colors.red;
        balance = null;
      });
      return;
    }

    rent ??= 0;
    food ??= 0;
    transport ??= 0;
    others ??= 0;

    double totalExpenses = rent + food + transport + others;
    double remainingBalance = income - totalExpenses;

    setState(() {
      balance = remainingBalance;
      if (remainingBalance < 0) {
        message = "You are overspending!";
        msgColor = Colors.red;
      } else {
        message = "You are saving money. Great job!";
        msgColor = Colors.green;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget Calculator"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTextField("Monthly Income", _incomeController),
            buildTextField("Rent / EMI", _rentController),
            buildTextField("Food Expenses", _foodController),
            buildTextField("Transport Expenses", _transportController),
            buildTextField("Other Expenses", _otherController),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: calculateBalance,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white),
                child: const Text("Calculate Balance"),
              ),
            ),
            const SizedBox(height: 20),
            if (balance != null)
              Center(
                child: Column(
                  children: [
                    Text(
                      "Remaining Balance: ₹${balance!.toStringAsFixed(2)}",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: msgColor),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      message,
                      style: TextStyle(fontSize: 16, color: msgColor),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
