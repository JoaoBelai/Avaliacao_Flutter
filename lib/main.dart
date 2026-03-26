import 'package:avaliacao1/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 254, 240, 232),
        fontFamily: GoogleFonts.montserrat().fontFamily,
        textTheme: TextTheme(
          bodyLarge: GoogleFonts.montserrat(fontWeight: FontWeight(700), color: Color.fromARGB(255, 28, 86, 115), fontSize: 36, ),

        )
      ),
      
      home: Home(),
    );
  }
}