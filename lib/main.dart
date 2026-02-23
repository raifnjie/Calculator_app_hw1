import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: CalculatorPage(toggleTheme: toggleTheme),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  final VoidCallback toggleTheme;

  const CalculatorPage({super.key, required this.toggleTheme});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = "0";
  double? _firstNumber;
  String? _operator;
  bool _shouldClear = false;

  void _onButtonPressed(String value) {
    setState(() {
      // AC button logic which clears everything
      if (value == "AC") {
        _display = "0";
        _firstNumber = null;
        _operator = null;
        _shouldClear = false;
        return;
      }

      // Positive / Negative toggle
      if (value == "±") {
        if (_display != "0") {
          if (_display.startsWith("-")) {
            _display = _display.substring(1);
          } else {
            _display = "-$_display";
          }
        }
        return;
      }

      // Number is pressed
      if (RegExp(r'[0-9]').hasMatch(value)) {
        if (_display == "0" || _shouldClear) {
          _display = value;
          _shouldClear = false;
        } else {
          _display += value;
        }
      }

      // Operator is pressed
      else if (["+", "-", "*", "/"].contains(value)) {
        _firstNumber = double.parse(_display);
        _operator = value;
        _shouldClear = true;
      }

      // Equals is pressed
      else if (value == "=") {
        if (_firstNumber != null && _operator != null) {
          double secondNumber = double.parse(_display);
          double result =
              _calculate(_firstNumber!, secondNumber, _operator!);

          _display = result.toString();
          _firstNumber = null;
          _operator = null;
        }
      }
    });
  }

//operand logic
  double _calculate(double num1, double num2, String operator) {
    switch (operator) {
      case '+':
        return num1 + num2;
      case '-':
        return num1 - num2;
      case '*':
        return num1 * num2;
      case '/':
        return num1 / num2;
      default:
        return 0;
    }
  }

  Widget buildButton(String text) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ElevatedButton(
        onPressed: () => _onButtonPressed(text),
        child: Text(
          text,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          // Display
          Expanded(
            flex: 2,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                _display,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Buttons
          Expanded(
            flex: 5,
            child: GridView.count(
              crossAxisCount: 4,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.2
,              children: [
                buildButton("AC"),
                buildButton("±"),
                buildButton("/"),
                buildButton("*"),

                buildButton("7"),
                buildButton("8"),
                buildButton("9"),
                buildButton("-"),

                buildButton("4"),
                buildButton("5"),
                buildButton("6"),
                buildButton("+"),

                buildButton("1"),
                buildButton("2"),
                buildButton("3"),
                buildButton("="),

                buildButton("0"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
