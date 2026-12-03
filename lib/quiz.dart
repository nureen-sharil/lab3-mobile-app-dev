import 'package:flutter/material.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/questions_screen.dart';

class Quiz extends StatefulWidget {
   Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
var activeScreen = 'start-screen';

void switchScreen() {
  setState(() {
    activeScreen = 'questions-screen';
  });
}

  @override
  Widget build(BuildContext context) {
    Widget currentScreen = StartScreen(switchScreen);

  if (activeScreen == 'questions-screen') {
    currentScreen = QuestionsScreen();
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