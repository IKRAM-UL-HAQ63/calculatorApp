import 'package:calculator_app/components.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Home_Screen extends StatefulWidget {
  const Home_Screen({super.key});

  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  var userInput = "";
  var answer = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        userInput.toString(),
                        style: TextStyle(fontSize: 30, color: Colors.white),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        answer.toString(),
                        style: TextStyle(fontSize: 30, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyBuutton(
                          title: 'AC',
                          onPressed: () {
                            userInput = "";
                            answer = "";
                            setState(() {});
                          },
                          bgColor: Color(0xffa5a5a5),
                          textColor: Colors.white,
                          fSize: 30,
                        ),
                        MyBuutton(
                          title: '+/-',
                          onPressed: () {
                            //userInput+="+/-";
                            setState(() {
                              setState(() {
                                if (userInput.isNotEmpty) {
                                  double? numValue = double.tryParse(userInput);
                                  if (numValue != null) {
                                    userInput = (-numValue).toString();
                                  } else {
                                    RegExp regex = RegExp(r"(\d+\.?\d*)$");
                                    Match? match = regex.firstMatch(userInput);
                                    if (match != null) {
                                      String lastNum = match.group(0)!;
                                      double val = double.parse(lastNum);
                                      String newNum = (-val).toString();
                                      userInput =
                                          userInput.substring(0, match.start) +
                                          newNum;
                                    }
                                  }
                                }
                              });
                            });
                          },
                          bgColor: Color(0xffA5A5A5),
                          textColor: Colors.white,
                          fSize: 30,
                        ),
                        MyBuutton(
                          title: "%",
                          onPressed: () {
                            userInput += "%";
                            setState(() {});
                          },
                          bgColor: Color(0xffA5A5A5),
                          textColor: Colors.white,
                          fSize: 40,
                        ),
                        MyBuutton(
                          title: "÷",
                          onPressed: () {
                            userInput += "÷";
                            setState(() {});
                          },
                          bgColor: Color(0xffffa00a),
                          textColor: Colors.white,
                          fSize: 40,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyBuutton(
                          title: '7',
                          onPressed: () {
                            userInput += "7";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: '8',
                          onPressed: () {
                            userInput += "8";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "9",
                          onPressed: () {
                            userInput += "9";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "X",
                          onPressed: () {
                            userInput += "x";
                            setState(() {});
                          },
                          bgColor: Color(0xffffa00a),
                          textColor: Colors.white,
                          fSize: 30,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyBuutton(
                          title: '4',
                          onPressed: () {
                            userInput += "4";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: '5',
                          onPressed: () {
                            userInput += "5";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "6",
                          onPressed: () {
                            userInput += "6";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "-",
                          onPressed: () {
                            userInput += "-";
                            setState(() {});
                          },
                          bgColor: Color(0xffffa00a),
                          textColor: Colors.white,
                          fSize: 60,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyBuutton(
                          title: '1',
                          onPressed: () {
                            userInput += "1";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: '2',
                          onPressed: () {
                            userInput += "2";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "3",
                          onPressed: () {
                            userInput += "3";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "+",
                          onPressed: () {
                            userInput += "+";
                            setState(() {});
                          },
                          bgColor: Color(0xffffa00a),
                          textColor: Colors.white,
                          fSize: 40,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyBuutton(
                          title: '.DEL',
                          onPressed: () {
                            userInput = userInput.substring(
                              0,
                              userInput.length - 1,
                            );
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 22,
                        ),
                        MyBuutton(
                          title: '0',
                          onPressed: () {
                            userInput += "0";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: '.',
                          onPressed: () {
                            userInput += ".";
                            setState(() {});
                          },
                          bgColor: Color(0xFF505050),
                          textColor: Colors.white,
                          fSize: 35,
                        ),
                        MyBuutton(
                          title: "=",
                          onPressed: () {
                            equalPress();
                            setState(() {});
                          },
                          bgColor: Color(0xffffa00a),
                          textColor: Colors.white,
                          fSize: 40,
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

  void equalPress() {
    String finalUserInput = userInput.replaceAll("x", "*").replaceAll("÷", "/");
    GrammarParser p = GrammarParser();
    Expression expression = p.parse(finalUserInput);
    ContextModel contextModel = ContextModel();
    double eval = expression.evaluate(EvaluationType.REAL, contextModel);
    answer = eval.toString();
  }
}
