import 'package:flutter/material.dart';
import '../widgets/neumorphic_button.dart';
import '../services/calculator_logic.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic calculator = CalculatorLogic();

  void onButtonTap(String value) {
    setState(() {
      calculator.input(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Верхняя часть / экран
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6EEF8),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(-8, -8),
                        blurRadius: 16,
                      ),
                      BoxShadow(
                        color: Color(0xFFB7C4D6),
                        offset: Offset(8, 8),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'Calculator',
                        style: TextStyle(
                          fontSize: 20,
                          color: Color(0xFF8B97A8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: Text(
                          calculator.display,
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4D5A70),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Кнопки
              Expanded(
                flex: 4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        NeumorphicButton(
                          text: 'C',
                          textColor: Colors.redAccent,
                          onTap: () => onButtonTap('C'),
                        ),
                        NeumorphicButton(
                          text: '⌫',
                          textColor: Colors.orange,
                          onTap: () => onButtonTap('⌫'),
                        ),
                        NeumorphicButton(
                          text: '%',
                          textColor: Colors.orange,
                          onTap: () => onButtonTap('%'),
                        ),
                        NeumorphicButton(
                          text: '÷',
                          textColor: Colors.blueAccent,
                          onTap: () => onButtonTap('÷'),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        NeumorphicButton(
                          text: '7',
                          onTap: () => onButtonTap('7'),
                        ),
                        NeumorphicButton(
                          text: '8',
                          onTap: () => onButtonTap('8'),
                        ),
                        NeumorphicButton(
                          text: '9',
                          onTap: () => onButtonTap('9'),
                        ),
                        NeumorphicButton(
                          text: '×',
                          textColor: Colors.blueAccent,
                          onTap: () => onButtonTap('×'),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        NeumorphicButton(
                          text: '4',
                          onTap: () => onButtonTap('4'),
                        ),
                        NeumorphicButton(
                          text: '5',
                          onTap: () => onButtonTap('5'),
                        ),
                        NeumorphicButton(
                          text: '6',
                          onTap: () => onButtonTap('6'),
                        ),
                        NeumorphicButton(
                          text: '-',
                          textColor: Colors.blueAccent,
                          onTap: () => onButtonTap('-'),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        NeumorphicButton(
                          text: '1',
                          onTap: () => onButtonTap('1'),
                        ),
                        NeumorphicButton(
                          text: '2',
                          onTap: () => onButtonTap('2'),
                        ),
                        NeumorphicButton(
                          text: '3',
                          onTap: () => onButtonTap('3'),
                        ),
                        NeumorphicButton(
                          text: '+',
                          textColor: Colors.blueAccent,
                          onTap: () => onButtonTap('+'),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        NeumorphicButton(
                          text: '+/-',
                          fontSize: 20,
                          onTap: () => onButtonTap('+/-'),
                        ),
                        NeumorphicButton(
                          text: '0',
                          onTap: () => onButtonTap('0'),
                        ),
                        NeumorphicButton(
                          text: '.',
                          onTap: () => onButtonTap('.'),
                        ),
                        NeumorphicButton(
                          text: '=',
                          textColor: Colors.green,
                          onTap: () => onButtonTap('='),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}