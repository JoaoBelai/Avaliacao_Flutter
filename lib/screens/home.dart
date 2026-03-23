import 'package:avaliacao1/components/RouteButton.dart';
import 'package:avaliacao1/components/MainTitle.dart';
import 'package:avaliacao1/screens/About.dart';
import 'package:avaliacao1/screens/Projects.dart';
import 'package:avaliacao1/screens/Stacks.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MainTitle(title: "Bem Vindo(a)!"),
              SizedBox(width: 35, height: 55,),
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration( 
                
                  border: Border.all(color:Color.fromARGB(255, 28, 86, 115), width: 5, style: BorderStyle.solid),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(500),
                    bottomRight: Radius.circular(500),
                    topLeft: Radius.circular(500),
                    topRight: Radius.circular(500),
                  ),
                ),
                child: Center(
                  child: SizedBox(
                    width: 250, 
                    height: 250, 
                    child: Image.asset('assets/imageHome.png', fit: BoxFit.contain,),
                  ) 
                )
                
              ),
              SizedBox(width: 35, height: 45,),
              Text(
                "Olá, é um prazer te ter aqui! Meu nome é João Belai e este é meu portifólio", 
                style: TextStyle(color: Color.fromARGB(255, 28, 86, 115), fontSize: 24, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              SizedBox(width: 35, height: 80,),
              Routebutton(text: "Sobre Mim", pagina: About(), image: "assets/info.png"),
              SizedBox(width: 35, height: 35,),
              Routebutton(text: "Minhas Stacks", pagina: Stacks(), image: "assets/stack.png"),
              SizedBox(width: 35, height: 35,),
              Routebutton(text: "Meus Projetos", pagina: Projects(), image: "assets/project.png")
            ],
          ),
        ) 
      ),
    );
  }
}