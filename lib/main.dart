import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Elegant Calculator',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF17171C),
        useMaterial3: true,
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _output = "0";
  String _history = "";
  double? _num1;
  String? _operand;
  bool _shouldReset = false;

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _history = "";
        _num1 = null;
        _operand = null;
        _shouldReset = false;
      } else if (buttonText == "⌫") {
        if (_output.length > 1) {
          _output = _output.substring(0, _output.length - 1);
        } else {
          _output = "0";
        }
      } else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "÷") {
        _num1 = double.tryParse(_output);
        _operand = buttonText;
        _history = "$_output $buttonText";
        _shouldReset = true;
      } else if (buttonText == "=") {
        if (_num1 != null && _operand != null) {
          double num2 = double.parse(_output);
          double result = 0;
          switch (_operand) {
            case "+": result = _num1! + num2; break;
            case "-": result = _num1! - num2; break;
            case "×": result = _num1! * num2; break;
            case "÷": result = num2 != 0 ? _num1! / num2 : 0; break;
          }
          _history = "$_num1 $_operand $num2 =";
          _output = _formatResult(result);
          _num1 = null;
          _operand = null;
          _shouldReset = true;
        }
      } else {
        if (_shouldReset || _output == "0") {
          _output = buttonText;
          _shouldReset = false;
        } else {
          if (buttonText == "." && _output.contains(".")) return;
          _output += buttonText;
        }
      }
    });
  }

  String _formatResult(double result) {
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    String s = result.toString();
    if (s.length > 10) s = s.substring(0, 10);
    return s;
  }

  Widget _buildButton(String text, {Color? bgColor, Color? textColor, bool isDouble = false}) {
    return Expanded(
      flex: isDouble ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () => _buttonPressed(text),
          borderRadius: BorderRadius.circular(24),
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              color: bgColor ?? const Color(0xFF2E2F3E),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: textColor ?? Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Display Area
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _history,
                      style: const TextStyle(fontSize: 24, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _output,
                        style: const TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Buttons Area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildButton("C", bgColor: const Color(0xFF4E505F)),
                      _buildButton("⌫", bgColor: const Color(0xFF4E505F)),
                      _buildButton("%", bgColor: const Color(0xFF4E505F)),
                      _buildButton("÷", bgColor: const Color(0xFF4B5EFC)),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton("7"),
                      _buildButton("8"),
                      _buildButton("9"),
                      _buildButton("×", bgColor: const Color(0xFF4B5EFC)),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton("4"),
                      _buildButton("5"),
                      _buildButton("6"),
                      _buildButton("-", bgColor: const Color(0xFF4B5EFC)),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton("1"),
                      _buildButton("2"),
                      _buildButton("3"),
                      _buildButton("+", bgColor: const Color(0xFF4B5EFC)),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton(".", isDouble: false),
                      _buildButton("0", isDouble: false),
                      _buildButton("=", isDouble: true, bgColor: const Color(0xFF4B5EFC)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
