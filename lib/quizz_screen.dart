import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_appp/answer_card.dart';
import 'package:quizz_appp/question_model.dart';
import 'package:quizz_appp/questions.dart';
import 'package:quizz_appp/result_screen.dart';

import 'my_button.dart';

class QuizzScreen extends StatefulWidget {
  const QuizzScreen({super.key});

  @override
  State<QuizzScreen> createState() => _QuizzScreenState();
}

class _QuizzScreenState extends State<QuizzScreen> {
  int? selectedAnswerIndex;
  int questionIndex = 0;
  int score = 0;
  int timeLeft = 6;
  Timer? timer;
  List<int> userAnswers = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userAnswers = List.filled(questions.length, -1);
    startTimer();
  }

  void startTimer() {
    timeLeft = 6;
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        timer.cancel();
        goToNextQuestion();
        userAnswers.add(-1);
      }
    });
  }

  void pickAnswer(int value) {
    setState(() {
      selectedAnswerIndex = value;
      userAnswers[questionIndex] = value;
      // if (selectedAnswerIndex == questions[questionIndex].correctAnswerIndex) {
      //   score++;
      // }
      // timer?.cancel();
      // userAnswers.add(selectedAnswerIndex!);
      //goToNextQuestion();
    });
    // selectedAnswerIndex = value;
    // final question = questions[questionIndex];
    // if (selectedAnswerIndex == question.correctAnswerIndex) {
    //   setState(() {
    //     score++;
    //   });
    // }
  }
  int calculateScore () {
    int total = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] == questions[i].correctAnswerIndex) {
        total ++;
      }
    }
    return total;
  }

  void goToNextQuestion() {
    timer?.cancel();
    if (questionIndex >= questions.length - 1) {
      showResult();
      return;
    }
    // if (selectedAnswerIndex == null) {
    //   userAnswers.add(-1);
    // }
    setState(() {
      questionIndex++;
      selectedAnswerIndex = null;
    });
    startTimer();

    // if (questionIndex < questions.length - 1) {
    //   setState(() {
    //     questionIndex++;
    //     selectedAnswerIndex = null;
    //   });
    // }
  }

  void showResult() {
    timer?.cancel();
    while (userAnswers.length < questions.length) {
      userAnswers.add(-1);
    }
    Get.offAll(
      () => ResultScreen(
        score: calculateScore(),
        questions: questions,
        userAnswers: userAnswers,
      ),
    );
    // Navigator.of(context).pushReplacement(
    //   MaterialPageRoute(
    //     builder:
    //         (_) => ResultScreen(
    //           score: score,
    //           questions: questions,
    //           userAnswers: userAnswers,
    //         ),
    //   ),
    // );
  }

  @override
  void dispose() {
    timer?.cancel();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isLastQuestion = questionIndex == questions.length - 1;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent.withOpacity(0.5),
        centerTitle: true,
        title: Text(
          'Trivia Tech',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              questions[questionIndex].question,
              style: TextStyle(fontSize: 21),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: questions[questionIndex].options.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap:
                    selectedAnswerIndex == null
                        ? () => pickAnswer(index)
                        : null,
                child: AnswerCard(
                  option: questions[questionIndex].options[index],
                  isSelected: selectedAnswerIndex == index,
                  currentIndex: index,
                  selectedAnswerIndex: selectedAnswerIndex,
                  correctAnswerIndex:
                      questions[questionIndex].correctAnswerIndex,
                ),
              );
              //Text(question.options[index]);
            },
          ),

          ElevatedButton(
            onPressed: () {
              // if (selectedAnswerIndex == null) {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     SnackBar(content: Text('Please Select an answer before going to the next question'))
              //   );
              //   return;
              // }
              goToNextQuestion();
            },
            child: Text(
              isLastQuestion ? 'Finish' : 'Next Question',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(Get.width * 0.9, Get.height * 0.08),
              backgroundColor: Colors.purpleAccent.withOpacity(0.5),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              timer?.cancel();
              if (questionIndex > 0) {
                setState(() {
                  questionIndex--;
                  selectedAnswerIndex =
                      userAnswers[questionIndex] == -1
                          ? null
                          : userAnswers[questionIndex];
                });
                startTimer();
              }

              // if (questionIndex == 0) {
              //   questionIndex = 0;
              //   selectedAnswerIndex = null;
              //
              // };
            },
            child: Text(
              'Previous Question',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(Get.width * 0.9, Get.height * 0.08),
              backgroundColor: Colors.purpleAccent.withOpacity(0.5),
            ),
          ),
          SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: Colors.purpleAccent.withOpacity(0.5),
            ),
            height: Get.height * 0.08,
            width: Get.width * 0.9,
            child: Center(
              child: Text(
                'Time Left: $timeLeft seconds',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // isLastQuestion ? MyButton(label: 'Finish', onpressed: () {
          //   Navigator.of(context).pushReplacement(MaterialPageRoute(
          //       builder: (_) => ResultScreen(score: score,)));
          // }) : MyButton(label: 'Next', onpressed: () {
          //   selectedAnswerIndex != null ? goToNextQuestion() : null;
          //   print('button clicked');
          // })
        ],
      ),
    );
  }
}
