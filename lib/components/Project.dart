import 'package:flutter/material.dart';

class Technologies{
  String logo;
  
  Technologies({required this.logo});
}

class Project extends StatelessWidget {
  String title;
  String image;
  String desc;
  List<Technologies> technologies;
  Project({super.key, required this.title, required this.image, required this.desc, required this.technologies});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsetsGeometry.all(15),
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
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 150,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.asset(image, fit: BoxFit.cover,),
            ),
          ),
          SizedBox(width: 10, height: 10,),
          Text(title, style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600),),
          SizedBox(width: 10, height: 5,),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Text(desc, style:  TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),),
          ),
          SizedBox(width: 10, height: 15,),
          Text("Tecnologias", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),),
          SizedBox(width: 10, height: 5,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: technologies.map((technology) {
                  return SizedBox(
                    width: 40,
                    height: 40,
                    child: Image.asset(technology.logo, fit: BoxFit.cover,),
                  );
                }).toList(),
          )
          

        ],
      )
    );
  }
}