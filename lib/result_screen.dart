import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_appp/home_page.dart';
import 'package:quizz_appp/questions.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final List questions;
  final List<int> userAnswers;

  const ResultScreen({
    super.key,
    required this.score,
    required this.questions,
    required this.userAnswers,
  });

  @override
  Widget build(BuildContext context) {
    // int rightCount = 0;
    // for (int i = 0; i < questions.length; i++) {
    //   if (userAnswers[i] == questions[i].correctAnswerIndex) {
    //     rightCount++;
    //   }
    // }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent.withOpacity(0.5),
        title: Text(
          'Result',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: Get.height * 0.02),
          SizedBox(
            width: Get.width * 0.5,
            child: Center(
              child: Text(
                textAlign: TextAlign.center,
                'Your Score: $score/${questions.length}',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          SizedBox(height: Get.height * 0.02),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: Get.height * 0.12,
                width: Get.width * 0.23,
                child: CircularProgressIndicator(
                  strokeWidth: 7,
                  value: score / 10,
                  color: Colors.green,
                  backgroundColor: Colors.red,
                ),
              ),
              SizedBox(
                height: Get.height * 0.06,
                child: Center(
                  child: Text(
                    '${(score / questions.length * 100).round()}%',
                    style: TextStyle(fontSize: 25),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Get.height * 0.035),
          Text(
            'Attempt Analysis',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: Get.height * 0.005),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Container(
              height: Get.height * 0.45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final question = questions[index];
                  final userAnswerIndex = userAnswers[index];
                  final correctAnswerIndex = question.correctAnswerIndex;
                  final bool isSkipped = userAnswerIndex == -1;
                  final bool isCorrect = userAnswerIndex == correctAnswerIndex;

                  return Card(
                    color:
                        isCorrect
                            ? Colors.green.shade100
                            : isSkipped
                            ? Colors.grey.shade100
                            : Colors.red.shade100,
                    child: ListTile(
                      leading: Icon(
                        isCorrect
                            ? Icons.check_circle
                            : isSkipped
                            ? Icons.access_time
                            : Icons.cancel,
                        color:
                            isCorrect
                                ? Colors.green
                                : isSkipped
                                ? Colors.grey
                                : Colors.red,
                      ),
                      title: Text(
                        question.question,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!isSkipped)
                            Text(
                              'Your Answer: ${question.options[userAnswerIndex]}',
                              style: TextStyle(
                                color: isCorrect ? Colors.green : Colors.red,
                              ),
                            ),
                          if (isCorrect && !isSkipped)
                            Text(
                              'Correct Answer: ${question.options[correctAnswerIndex]}',
                              style: TextStyle(color: Colors.green),
                            ),
                          if (isSkipped)
                            Text(
                              'You didn\'t answer this question.',
                              style: TextStyle(color: Colors.grey.shade900),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: Get.height * 0.03),

          ElevatedButton(
            onPressed: () {
              Get.offAll(() => HomePage());
            },
            child: Text(
              'Restart',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(Get.width * 0.9, Get.height * 0.065),
              backgroundColor: Colors.purpleAccent.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:quizz_appp/home_page.dart';
// import 'package:quizz_appp/questions.dart';
// import 'package:quizz_appp/quizz_screen.dart';
//
// class ResultScreen extends StatefulWidget {
//   final int score;
//   final List<int> userAnswers;
//   const ResultScreen({super.key, required this.score, required this.userAnswers});
//
//   @override
//   State<ResultScreen> createState() => _ResultScreenState();
// }
//
// class _ResultScreenState extends State<ResultScreen> {
//   void  restartQuiz(){
//     setState(() {
//  //selectedAnswerIndex = null;
//  //questionIdex = 0;
//       Get.to((HomePage()));
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     int correctCount = 0;
//     for (int i = 0; i < questions.length; i++) {
//       if (userAnswers[i] == questions[i].correctAnswerIndex) {
//         correctCount ++;
//       }
//     }
//     return Scaffold(
//       backgroundColor: Colors.orangeAccent.shade100,
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Text('Result', style: TextStyle(fontSize: 30)),
//           SizedBox(width: 1000,
//             child: Center(
//               child: Text(
//                 'Your Score: ${widget.score}/${questions.length}',
//                 style: TextStyle(fontSize: 34, fontWeight: FontWeight.w500),
//               ),
//             ),
//           ),
//           Stack(alignment: Alignment.center,
//             children: [
//               SizedBox(
//                 height: 250,
//                 width: 250,
//                 child: CircularProgressIndicator(
//                   strokeWidth: 10,
//                   value: widget.score/10,
//                   color: Colors.green,
//                   backgroundColor: Colors.red,
//                 ),
//               ),
//               SizedBox( height: 60,
//                   child: Center(child: Text('${(widget.score/ questions.length * 100).round()}%', style: TextStyle(fontSize: 50),)))
//             ],
//           ),
//           ElevatedButton(
//             onPressed: () {
//               restartQuiz();
//             },
//             child: Text('Restart',
//               style: TextStyle(fontSize: 20),
//             ),
//             style: ElevatedButton.styleFrom(minimumSize: Size(300, 70)),
//           ),
//         ],
//       ),
//     );
//   }
// }
