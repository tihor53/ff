import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Calculator()));

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String text = '';
  double num1 = 0;
  String op = '';

  void press(String val) {
    setState(() {
      if (val == 'C') {
        text = '';
        num1 = 0;
        op = '';
      } else if ('+-×÷'.contains(val)) {
        if (text.isEmpty) return;
        num1 = double.parse(text);
        op = val;
        text = '';
      } else if (val == '=') {
        if (text.isEmpty || op.isEmpty) return;
        final num2 = double.parse(text);
        if (op == '+') text = (num1 + num2).toString();
        if (op == '-') text = (num1 - num2).toString();
        if (op == '×') text = (num1 * num2).toString();
        if (op == '÷') text = (num1 / num2).toString();
        op = '';
      } else {
        text += val;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const keys = ['7', '8', '9', '÷', '4', '5', '6', '×', '1', '2', '3', '-', 'C', '0', '=', '+'];

    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                text.isEmpty ? '0' : text,
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: GridView.builder(
              itemCount: keys.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
              itemBuilder: (_, i) {
                final value = keys[i];
                return Padding(
                  padding: const EdgeInsets.all(6),
                  child: ElevatedButton(
                    onPressed: () => press(value),
                    child: Text(value, style: const TextStyle(fontSize: 22)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
