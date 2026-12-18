import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/models/quiz_question_model.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }

  final void Function (String answer) onSelectAnswer;
}

class _QuestionsScreenState extends State<QuestionsScreen> {

  //This track the current question the user is on
  var currentQuestionNumber = 0;

  //This increment the current question number by 1 when the user answers a question
  void answerQuestion(String selectedAnswer) {

    widget.onSelectAnswer(selectedAnswer);

    setState(() {
    currentQuestionNumber++;  
    });
  }


  @override
  Widget build(BuildContext context) {
    //currentQuestion keeps track of the current question being shown to the user
    final currentQuestion = questions[currentQuestionNumber]; 

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(currentQuestion.questions, style: GoogleFonts.lato(
            color: Colors.white,
            fontSize: 24,
          ),
          ), //Text
         ...currentQuestion.getShuffledAnswers().map(
          (answer)  {
            return AnswerButton(
              answerText: answer,
              onTap: () {
                answerQuestion(answer);
              },
            );
          }
         )
        ], //Children
      ),
    ); //Center
  }
}
