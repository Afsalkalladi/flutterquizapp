import '../models/question_model.dart';

class QuizLogic {
  final List<Question> questions;

  int currentQuestionIndex = 0;
  int score = 0;

 QuizLogic({required this.questions}) {
  questions.shuffle();
}

  Question get currentQuestion {
    return questions[currentQuestionIndex];
  }

  void checkAnswer(int selectedIndex) {
    if (selectedIndex ==
        currentQuestion.correctAnswerIndex) {
      score++;
    }
  }

  bool nextQuestion() {
    if (currentQuestionIndex <
        questions.length - 1) {
      currentQuestionIndex++;
      return true;
    }

    return false;
  }

  bool get isFinished {
    return currentQuestionIndex >=
        questions.length - 1;
  }

  void resetQuiz() {
    currentQuestionIndex = 0;
    score = 0;
  }
}