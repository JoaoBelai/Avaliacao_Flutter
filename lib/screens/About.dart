import 'package:avaliacao1/components/CardAbout.dart';
import 'package:avaliacao1/components/MainTitle.dart';
import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});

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
              MainTitle(title: "Sobre Mim!"),
              SizedBox(width: 35, height: 65,),
              CardAbout(
                title: "Sobre Mim", 
                image: "assets/ImageAbout1", 
                text: "Tenho 20 anos, moro em Campinas e sou apaixonado por tecnologia, basquete e Corinthians. No meu tempo livre gosto de sair com meus amigos, jogar video game e jogar basquete."
              )
            ],
          ),
        ) 
      ),
    );
  }
}