import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String label;
  final Function onpressed;
  const MyButton({super.key, required this.label, required this.onpressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.red,
      onTap: onpressed(),
      child: Container(
        color: Colors.orangeAccent,
        height: 50,
        width: 350,
        child: Center(child: Text(label)),
      ),
    );
  }
}
