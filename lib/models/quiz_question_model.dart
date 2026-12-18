class QuizQuestionModel {
  const QuizQuestionModel(this.questions, this.answers);

  final  String questions;
  //Final does not allow you to modify the contents of the list
  //but can be rearranged instead
  final List<String> answers;
  
   List<String> getShuffledAnswers() {
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}