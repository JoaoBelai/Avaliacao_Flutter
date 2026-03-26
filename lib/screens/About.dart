import 'package:avaliacao1/components/CardAbout.dart';
import 'package:avaliacao1/components/MyLinks.dart';
import 'package:avaliacao1/components/MainTitle.dart';
import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
              child: Column(
                children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MainTitle(title: "Sobre Mim!"),
                        SizedBox(width: 35, height: 65,),
                        CardAbout(
                          title: "Sobre Mim", 
                          image: "assets/imageAbout1.png", 
                          text: "Tenho 20 anos, moro em Campinas e sou apaixonado por tecnologia, basquete e Corinthians. No meu tempo livre gosto de sair com meus amigos, jogar video game e jogar basquete."
                        ),
                        SizedBox(width: 35, height: 45,),
                        CardAbout(
                          title: "Carreira e Formação", 
                          image: "assets/imageAbout2.png", 
                          text: "Eu tenho dois diplomas técnicos, um pela ETEC de Hortolândia outro pelo SENAI Roberto Mange, ambos de desenvolvimento de sistemas. Estou cursando Bacharelado em Ciências da computação na Unimetrocamp e atualmente atuo como desenvolvedor fullstack na Bosch Campinas, empresa aonde estou a 1 ano."
                        ),
                        SizedBox(width: 35, height: 55,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Redes Sociais", style: TextStyle(color: Color.fromARGB(255, 28, 86, 115), fontSize: 24, fontWeight: FontWeight.w600)),
                            SizedBox(width: 35, height: 20,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                  MyLinks(url: "https://github.com/JoaoBelai", image: "assets/github.png"),
                                  MyLinks(url: "https://www.linkedin.com/in/joao-pedro-belai-27611b299/", image: "assets/likedin.png"),
                                  MyLinks(url: "https://www.instagram.com/joao_belai/", image: "assets/instagram.png")
                              ],
                            ),
                          ],
                        )
                        
                      ],
                    ),
                ],
              )
              
          ),
    );
  }
}