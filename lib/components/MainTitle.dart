import 'package:flutter/material.dart';

class MainTitle extends StatelessWidget {
  String title;
  MainTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: TextStyle(color: Color.fromARGB(255, 28, 86, 115), fontSize: 36, fontWeight: FontWeight.w700));
  }
}