import 'package:flutter/material.dart';

class Routebutton extends StatelessWidget {
  String text;
  String image;
  Widget pagina;
  Routebutton({super.key, required this.text, required this.pagina, required this.image});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
        fixedSize: Size(300, 50),
        padding: EdgeInsets.all(0)
      ),
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> pagina));
      }, 
      child: 
        Container(
          width: 300,
          height: 50,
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
          child: 
            Padding(
              padding: EdgeInsetsGeometry.directional(start: 25, end: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(image,),
                  Text(text, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600),)   
                ]
              )   
            ) 
        )
      
    );
  }
}