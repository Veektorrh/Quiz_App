import 'package:flutter/material.dart';
import 'package:quizz_appp/questions.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  const ResultScreen({super.key, required this.score});
  void goToPreviousQuestion() {
    setState(() {
      questionIndex--;
      selectedAnswerIndex = null;
    });
    if (questionIndex <= 0) {
      return;
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Text('Result', style: TextStyle(fontSize: 30)),
        centerTitle: true,
      ),
      backgroundColor: Colors.orangeAccent.shade100,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 1000,
            child: Center(
              child: Text(
                'Your Score: $score/${questions.length}',
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          Stack(alignment: Alignment.center,
            children: [
              SizedBox(
                height: 250,
                width: 250,
                child: CircularProgressIndicator(
                  strokeWidth: 10,
                  value: score/10,
                  color: Colors.green,
                  backgroundColor: Colors.white,
                ),
              ),
              SizedBox( height: 60,
                  child: Center(child: Text('${(score/ questions.length * 100).round()}%', style: TextStyle(fontSize: 50),)))
            ],
          ),
          ElevatedButton(
            onPressed: () {
              restartQuiz();
            },
            child: Text('Restart',
              style: TextStyle(fontSize: 20),
            ),
            style: ElevatedButton.styleFrom(minimumSize: Size(300, 70)),
          ),
        ],
      ),
    );
  }
}
