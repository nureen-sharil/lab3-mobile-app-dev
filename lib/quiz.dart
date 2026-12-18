import 'package:flutter/material.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
   Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List <String> selectedAnswers = [];
  var activeScreen = 'start-screen';

void switchScreen() {
  setState(() {
    activeScreen = 'questions-screen';
  });
}

//Store the answers the user has selected from QuestionScreen
void chooseAnswer (String answer) {
  selectedAnswers.add(answer);

  //Condition for reset after user finishes the quiz
  if (selectedAnswers.length == questions.length) {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'start-screen';
    });
  }
}

  @override
  Widget build(BuildContext context) {
    Widget currentScreen = StartScreen(switchScreen);

  if (activeScreen == 'questions-screen') {
    currentScreen = QuestionsScreen(onSelectAnswer:chooseAnswer);
  }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ), //LinearGradient
          ), //BoxDecoration

          child: currentScreen,
        ), //Container
      ), //Scaffold
    ); //MaterialApp
  }
}