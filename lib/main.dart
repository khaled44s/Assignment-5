import 'package:calculator/button.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var myTextStyle = TextStyle(
    fontSize: 40,
    color: Colors.white,
  );

  var userQuestion = '';
  var userAns = '';

  final List<String> buttons = [
    'C',
    'DEL',
    '%',
    '/',
    '9',
    '8',
    '7',
    'x',
    '6',
    '5',
    '4',
    '-',
    '3',
    '2',
    '1',
    '+',
    '0',
    '.',
    'ANS',
    '=',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: Column(
        children: [
          Expanded(
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 50,
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    alignment: Alignment.centerLeft,
                    child: Text(userQuestion, style: myTextStyle),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    alignment: Alignment.centerRight,
                    child: Text(userAns, style: myTextStyle),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              child: GridView.builder(
                itemCount: buttons.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                ),
                itemBuilder: (BuildContext context, int index) {
                  if (index == 0) {
                    return MyButton(
                      buttonTaped: () {
                        setState(() {
                          userQuestion = '';
                          userAns = '0';
                        });
                      },
                      buttonText: buttons[index],
                      color: Colors.yellow[400],
                      textColor: Colors.black,
                    );
                  }
                  else if(index == 1){
                    return MyButton(
                      buttonTaped: () {
                        setState(() {
                          userQuestion = userQuestion.substring(0, userQuestion.length-1);
                        });
                      },
                      buttonText: buttons[index],
                      color: Colors.yellow[400],
                      textColor: Colors.black,
                    );
                  }
                  else if(index == buttons.length-1) {
                    return MyButton(
                      buttonTaped: () {
                        setState(() {
                          CalculateAnswer();
                        });
                      },
                      buttonText: buttons[index],
                      color: Colors.pink[200],
                      textColor: Colors.white,
                    );
                  }
                  else{
                    return MyButton(
                      buttonTaped: () {
                        setState(() {
                          userQuestion = userQuestion + buttons[index];
                        });
                      },
                      buttonText: buttons[index],
                      color: isOperator(buttons[index])
                          ? Colors.pink[200]
                          : Colors.cyan[200],
                      textColor: isOperator(buttons[index])
                          ? Colors.white
                          : Colors.white,
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool isOperator(String x) {
    if (x == '%' || x == '/' || x == 'x' || x == '-' || x == '+' || x == '=') {
      return true;
    }
    return false;
  }


  void CalculateAnswer() {
    String finalQues = userQuestion;
    finalQues = finalQues.replaceAll('x', '*');
    Parser p = Parser();
    Expression exp = p.parse(finalQues);
    ContextModel cm = ContextModel();
    double ans = exp.evaluate(EvaluationType.REAL, cm);
    userAns = ans.toString();
    //userQuestion = userAns;
  }

}


