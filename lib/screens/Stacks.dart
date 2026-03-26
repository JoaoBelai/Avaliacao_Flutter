import 'package:avaliacao1/components/DropDown.dart';
import 'package:avaliacao1/components/MainTitle.dart';
import 'package:flutter/material.dart';

class Stacks extends StatelessWidget {
  const Stacks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MainTitle(title: "Minhas Stacks"),
              SizedBox(width: 60, height: 60,),
              Dropdown(
                icone: "front.png", 
                title: "FrontEnd", 
                items: [
                  ListItem(logo: "react.png", name: 'React'),
                  ListItem(logo: "typescript.png", name: 'TypeScript'),
                  ListItem(logo: "next.png", name: 'Next Js'),
                ],
              ),
              SizedBox(width: 10, height: 35,),
              Dropdown(
                icone: "back.png", 
                title: "BackEnd", 
                items: [
                  ListItem(logo: "spring.png", name: 'SpringBoot'), 
                  ListItem(logo: "fast.png", name: 'FastAPI'), 
                  ListItem(logo: "django.png", name: 'Django'),
                ],
              ),
              SizedBox(width: 10, height: 35,),
              Dropdown(
                icone: "banco.png", 
                title: "Banco de dados", 
                items: [
                  ListItem(logo: "mysql.png", name: 'MySQL'),
                  ListItem(logo: "postgress.png", name: 'PostgreSQL'),
                  ListItem(logo: "sqlite.png", name: 'SQLite'),
                ],
              ),
              SizedBox(width: 10, height: 35,),
              Dropdown(
                icone: "mobile.png", 
                title: "Mobile", 
                items: [
                  ListItem(logo: "flutter.png", name: 'Flutter'),
                  ListItem(logo: "react.png", name: 'React Native'),
                ],
              )
                        
          ],
        )  
      ),
    );
  }
}