import 'package:flutter/material.dart';

import '../logic/quiz_logic.dart';
import '../models/question_model.dart';
import '../services/question_service.dart';
import '../widgets/option_tile.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizLogic? quizLogic;

  bool isAnswered = false;

  int? selectedAnswerIndex;

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    List<Question> questions =
        await QuestionService.loadQuestions();

    quizLogic = QuizLogic(
      questions: questions,
    );

    setState(() {});
  }

  void selectAnswer(int selectedIndex) {
    if (isAnswered) return;

    isAnswered = true;

    selectedAnswerIndex = selectedIndex;

    quizLogic!.checkAnswer(selectedIndex);

    setState(() {});

    Future.delayed(
      const Duration(milliseconds: 800),
      () {
        bool hasNext = quizLogic!.nextQuestion();

        if (!hasNext) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return ResultScreen(
                score: quizLogic!.score,
                totalQuestions:
                    quizLogic!.questions.length,
                onRestart: () {
                  Navigator.pop(context);

                  setState(() {
                    quizLogic!.resetQuiz();

                    isAnswered = false;

                    selectedAnswerIndex = null;
                  });
                },
              );
            },
          );
        } else {
          setState(() {
            isAnswered = false;

            selectedAnswerIndex = null;
          });
        }
      },
    );
  }

  Color getOptionColor(int index) {
    if (!isAnswered) {
      return Colors.blue;
    }

    int correctIndex =
        quizLogic!
            .currentQuestion
            .correctAnswerIndex;

    if (index == correctIndex) {
      return Colors.green;
    }

    if (index == selectedAnswerIndex) {
      return Colors.red;
    }

    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    if (quizLogic == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    Question currentQuestion =
        quizLogic!.currentQuestion;

    return Scaffold(
      backgroundColor:
          Theme.of(context)
              .colorScheme
              .surface,

      appBar: AppBar(
        title: const Text('Quiz App'),

        centerTitle: true,

        elevation: 0,

        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                quizLogic!.resetQuiz();

                isAnswered = false;

                selectedAnswerIndex = null;
              });
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 600,

            margin: const EdgeInsets.all(20),

            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color:
                  Theme.of(context)
                      .cardColor,

              borderRadius:
                  BorderRadius.circular(
                24,
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(
                    0.08,
                  ),

                  blurRadius: 20,

                  offset: const Offset(
                    0,
                    8,
                  ),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch,

              children: [
                Text(
                  'Question ${quizLogic!.currentQuestionIndex + 1} / ${quizLogic!.questions.length}',

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.w500,
                    color: Colors.grey,
                  ),

                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                Text(
                  currentQuestion.question,

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight.bold,
                  ),

                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                ...List.generate(
                  currentQuestion
                      .options.length,
                  (index) {
                    return OptionTile(
                      text:
                          currentQuestion
                              .options[index],

                      backgroundColor:
                          getOptionColor(
                        index,
                      ),

                      isDisabled:
                          isAnswered,

                      onTap: () {
                        selectAnswer(index);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}