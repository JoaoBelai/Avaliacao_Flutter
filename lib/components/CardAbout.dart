import 'package:flutter/material.dart';

class CardAbout extends StatelessWidget {
  String title;
  String image;
  String text;
  CardAbout({super.key, required this.title, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(title, style: TextStyle(color: Color.fromARGB(255, 28, 86, 115), fontSize: 24, fontWeight:FontWeight.bold)),
        Container(
          width: 365,
          height: 182,
          decoration: BoxDecoration( 
            gradient: LinearGradient(colors: <Color>[Color.fromARGB(255, 10, 52, 76), Color.fromARGB(255, 28, 86, 115)], begin: AlignmentGeometry.centerStart, end: AlignmentGeometry.centerEnd),
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Color(0x71000000),
                offset: Offset(
                  0,
                  2,
                ),
                spreadRadius: 2,
              )
            ],
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15),
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                SizedBox(
                  width: 182,
                  height: 182,
                  child: Padding(
                    padding: EdgeInsetsGeometry.directional(start: 15, end: 15, top: 20, bottom: 20),
                    child: Text(text, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w500), textAlign: TextAlign.justify,),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                  child: Image.asset(
                    image,
                    width: 182,
                    height: 182,
                    fit: BoxFit.cover,
                  ),
                )
            ],
          ),
        )
      ],
    ); 
    
    
  }
}