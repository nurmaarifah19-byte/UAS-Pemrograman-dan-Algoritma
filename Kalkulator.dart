import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Flutter',
      theme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = '0';
  String firstNumber = '';
  String operator = '';
  bool newNumber = true;

  void buttonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        display = '0';
        firstNumber = '';
        operator = '';
        newNumber = true;
      } else if (value == 'DEL') {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
        } else {
          display = '0';
        }
      } else if (['+', '-', '×', '÷'].contains(value)) {
        firstNumber = display;
        operator = value;
        newNumber = true;
      } else if (value == '=') {
        calculate();
      } else if (value == '.') {
        if (newNumber) {
          display = '0.';
          newNumber = false;
        } else if (!display.contains('.')) {
          display += '.';
        }
      } else {
        if (newNumber || display == '0') {
          display = value;
          newNumber = false;
        } else {
          display += value;
        }
      }
    });
  }

  void calculate() {
    if (firstNumber.isEmpty || operator.isEmpty) {
      return;
    }

    double num1 = double.parse(firstNumber);
    double num2 = double.parse(display);
    double result = 0;

    switch (operator) {
      case '+':
        result = num1 + num2;
        break;

      case '-':
        result = num1 - num2;
        break;

      case '×':
        result = num1 * num2;
        break;

      case '÷':
        if (num2 == 0) {
          display = 'Error';
          firstNumber = '';
          operator = '';
          newNumber = true;
          return;
        }
        result = num1 / num2;
        break;
    }

    display = result % 1 == 0 ? result.toInt().toString() : result.toString();

    firstNumber = '';
    operator = '';
    newNumber = true;
  }

  Widget buildButton(
    String text, {
    Color color = const Color(0xFF252A34),
    Color textColor = Colors.white,
    int flex = 1,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 75,
          child: ElevatedButton(
            onPressed: () => buttonPressed(text),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: textColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151922),
      appBar: AppBar(
        backgroundColor: const Color(0xFF151922),
        title: const Text(
          'Nur Maarifah',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                alignment: Alignment.bottomRight,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Text(
                    display,
                    style: const TextStyle(
                      fontSize: 55,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 5,
              child: Column(
                children: [
                  Row(
                    children: [
                      buildButton('AC', color: Colors.redAccent),
                      buildButton('DEL', color: Colors.orange),
                      buildButton('÷', color: const Color(0xFF3478F6)),
                    ],
                  ),

                  Row(
                    children: [
                      buildButton('7'),
                      buildButton('8'),
                      buildButton('9'),
                      buildButton('×', color: const Color(0xFF3478F6)),
                    ],
                  ),

                  Row(
                    children: [
                      buildButton('4'),
                      buildButton('5'),
                      buildButton('6'),
                      buildButton('-', color: const Color(0xFF3478F6)),
                    ],
                  ),

                  Row(
                    children: [
                      buildButton('1'),
                      buildButton('2'),
                      buildButton('3'),
                      buildButton('+', color: const Color(0xFF3478F6)),
                    ],
                  ),

                  Row(
                    children: [
                      buildButton('0', flex: 2),
                      buildButton('.'),
                      buildButton('=', color: Colors.green),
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
