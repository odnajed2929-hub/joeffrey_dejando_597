import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String title = "Homepage";
  int counter = 0;
  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double total = 0;

  @override
  void initState() {
    super.initState();
    number1.text = "0";
    number2.text = "0";
    total = 0;
  }
  void handleAddition() {
    double num1 = double.tryParse(number1.text) ?? 0;
    double num2 = double.tryParse(number2.text) ?? 0;
    setState(() {
      total = num1 + num2;
    });
  }
  void handleSubtraction() {
    double num1 = double.tryParse(number1.text) ?? 0;
    double num2 = double.tryParse(number2.text) ?? 0;
    setState(() {
      total = num1 - num2;
    });
  }
  void handleMultiplication() {
    double num1 = double.tryParse(number1.text) ?? 0;
    double num2 = double.tryParse(number2.text) ?? 0;
    setState(() {
      total = num1 * num2;
    });
  }
  void handleButtonClick() {
    setState(() {
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Lab Activity 1"))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: number1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter first number",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: number2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter second number",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: handleAddition, child: Text("Add")),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: handleSubtraction, child: Text("Subtract")),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: handleMultiplication, child: Text("Multiply")),
            SizedBox(height: 30),
            Text(
              'Total: $total',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
