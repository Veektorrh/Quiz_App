import 'package:flutter/material.dart';

class AnswerCard extends StatelessWidget {
  final String option;
  final bool isSelected;
  final int? correctAnswerIndex;
  final int? selectedAnswerIndex;
  final int currentIndex;

  const AnswerCard({
    super.key,
    required this.option,
    required this.isSelected,
    this.correctAnswerIndex,
    this.selectedAnswerIndex,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isCorrectAnswer = currentIndex == correctAnswerIndex;
    final isWrongAnswer = !isCorrectAnswer && isSelected;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10),
      child: selectedAnswerIndex != null ?
      Container(
        height: 70,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.purpleAccent.withOpacity(0.5): null,
          // color: isCorrectAnswer
          //     ? Colors.green
          //     : isWrongAnswer
          //     ? Colors.red
          //     : null,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            width: 4,
            color: Colors.purple

          ),
        ),
        child: Text(option, style: TextStyle(fontSize: 16)),
      ): Container(
        height: 70,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: null,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            width: 4,
            color: Colors.purple,
          ),
        ),
        child: Text(option, style: TextStyle(fontSize: 16)),
      ) ,
    );
  }
}
