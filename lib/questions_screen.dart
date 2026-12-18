import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  @override
  Widget build(BuildContext context) {
    final currentQuestion = "Why is this a question";

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(currentQuestion, style: GoogleFonts.lato(
            color: Colors.white,
            fontSize: 24,
          ),
          ), //Text
          AnswerButton(
            answerText: "Answer A",
            onTap: () {},
          ),
        ], //Children
      ),
    ); //Center
  }
}
