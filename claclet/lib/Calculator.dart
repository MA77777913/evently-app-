import 'package:claclet/Calc_Button.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  Calculator({super.key});

  static const String routeName = "clac";

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String resultText = "";
  String operator = "";
  String lhs = "";
  bool isEqualClick = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(33),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      alignment: Alignment.centerRight,
                      child: Text(
                        resultText,
                        style: TextStyle(color: Colors.white, fontSize: 50),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      child: Text(
                        operator,
                        style: TextStyle(color: Colors.white, fontSize: 50),
                      ),
                    ),

                    Container(
                      alignment: Alignment.centerRight,
                      child: Text(
                        lhs,
                        style: TextStyle(color: Colors.white, fontSize: 50),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CalcButton(
                                  label: "Ac",
                                  isDigit: false,
                                  onPressed: () {},
                                ),
                                CalcButton(
                                  icon: Icons.backspace_outlined,
                                  onPressed: () {},
                                ),
                                CalcButton(
                                  label: "/",
                                  onPressed: () {
                                    onOperaatorClick("/");
                                  },
                                ),
                              ],
                            ),
                          ),
                          digitRow(["7", "8", "9"]),
                          digitRow(["4", "5", "6"]),
                          digitRow(["1", "2", "3"]),
                          Expanded(
                            child: Row(
                              spacing: 15,

                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: CalcButton(
                                    label: "0",
                                    onPressed: () {
                                      onDigitClick("0");
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: CalcButton(
                                    label: ".",
                                    onPressed: () {
                                      onDigitClick(".");
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      flex: 1,
                      child: Column(
                        spacing: 0,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: CalcButton(
                                label: "*",
                                onPressed: () {
                                  onOperaatorClick("*");
                                },
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: CalcButton(
                                label: "-",
                                onPressed: () {
                                  onOperaatorClick("-");
                                },
                              ),
                            ),
                          ),

                          Expanded(
                            flex: 4,
                            child: CalcButton(
                              label: "+",
                              onPressed: () {
                                onOperaatorClick("+");
                              },
                            ),
                          ),
                          SizedBox(height: 8),
                          Expanded(
                            flex: 4,
                            child: CalcButton(
                              label: "=",
                              onPressed: () {
                                onEqualClick();
                              },
                            ),
                          ),
                        ],
                      ),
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

  Widget digitRow(List<String> digits) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          for (final digit in digits)
            CalcButton(
              label: digit,
              onPressed: () {
                onDigitClick(digit);
              },
            ),
        ],
      ),
    );
  }

  onEqualClick() {
    String rhs = resultText;
    resultText = calculat(rhs: rhs, lhs: lhs, operator: operator);
    isEqualClick = true;
    lhs = "";
    operator = "";
    setState(() {});
  }

  onDigitClick(String digit) {
    if (isEqualClick) {
      resultText = "";
    }
    if (digit == "." && resultText.contains(".")) {
      return;
    }
    setState(() {
      resultText += digit;
    });
  }

  onOperaatorClick(String clickoperator) {
    if (operator.isEmpty) {
      lhs = resultText;
    } else {
      String rhs = resultText;
      lhs = calculat(rhs: rhs, lhs: lhs, operator: operator);
    }
    operator = clickoperator;
    resultText = "";
    setState(() {});
  }

  String calculat({
    required String rhs,
    required String lhs,
    required String operator,
  }) {
    double left = double.parse(lhs);
    double right = double.parse(rhs);
    double result = 0;
    switch (operator) {
      case "+":
        result = left + right;
        break;
      case "-":
        result = left - right;
        break;
      case "*":
        result = left * right;
        break;
      case "/":
        if (right != 0) {
          result = left / right;
        } else {
          throw Exception("no");
        }
        break;
    }
    return result.toString();
  }
}
