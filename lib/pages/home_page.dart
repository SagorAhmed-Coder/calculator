import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'my_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

   final List<String> buttons = [
       'C','DEL','%','/',
       '9','8','7','*',
       '6','5','4','-',
       '3','2','1','+',
       '0','.','ANS','=',
   ];


   bool isOperator(String x){
     if(x=='+'||x=='-'|| x == '*' || x == '/'|| x== '%'|| x == '='){
       return true;
     } else{
       return false;
     }
   }
   
   var question= '';
   var answar = '';

   void equalPress(){
     String finalQuestion = question;
     ExpressionParser p = GrammarParser();
     Expression exp = p.parse(finalQuestion);
     var context = ContextModel();
     var evaluator = RealEvaluator(context);
     num eval = evaluator.evaluate(exp);

     answar = eval.toString();
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.deepPurple[100],
        body: Column(
          children: [
            Expanded(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(height: 50,),
                    Padding(
                      padding: const EdgeInsets.only(left: 21),
                      child: Container(
                          alignment: Alignment.centerLeft,
                          child: Text(question,style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),)),
                    ),
                   // const SizedBox(height: 25,),
                    Padding(
                      padding: const EdgeInsets.only(right: 32),
                      child: Container(
                        alignment: Alignment.centerRight,
                          child: Text(answar,style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),)),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: GridView.builder(
                    itemCount: buttons.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                      itemBuilder: (BuildContext context,int index){
                      if(index == 0){
                        return MyButton(
                          buttonTapped: () {
                           setState(() {
                             question = '';
                           });
                          },
                          color: Colors.green,
                          textColor: Colors.white,
                          buttonText: buttons[index],
                        );
                      } else if(index == 1){
                        return MyButton(
                          buttonTapped: (){
                            setState(() {
                            question = question.substring(0,question.length -1);
                            });
                          },
                          color: Colors.red,
                          textColor: Colors.white,
                          buttonText: buttons[index],
                        );
                      } else if(index == buttons.length-1){
                        return MyButton(
                          buttonTapped: (){
                            setState(() {
                              equalPress();
                            });
                          },
                          color: Colors.red,
                          textColor: Colors.white,
                          buttonText: buttons[index],
                        );
                      }

                      else{
                        return MyButton(
                              buttonTapped: (){
                                setState(() {
                                  question += buttons[index];
                                });
                              },
                              color: isOperator(buttons[index]) ? Colors.deepPurple : Colors.deepPurple.shade50,
                              textColor: isOperator(buttons[index]) ?Colors.white : Colors.deepPurple,
                              buttonText: buttons[index],
                          );
                      }
                    })
                ),
              ),
            ),
          ],
        ),
    );
  }
}



























