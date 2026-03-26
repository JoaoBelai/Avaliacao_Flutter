import 'package:avaliacao1/components/MainTitle.dart';
import 'package:avaliacao1/components/Project.dart';
import 'package:flutter/material.dart';

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MainTitle(title: "Meus Projetos"),
              SizedBox(width: 60, height: 40,),
              Project(
                title: "CORA", 
                image: "cora.png", 
                desc: "CORA é um projeto desenvolvido no Hackathon para a área de viagens da Bosch, T2E. O projeto consiste em uma automação no processo de execução das solicitações de cartões corporativos e aumento de limite, e na disponibilização de dados informativos em dashboards para a equipe.", 
                technologies: [
                  Technologies(logo: "react.png"),
                  Technologies(logo: "fast.png"),
                ]
              ),
              SizedBox(width: 60, height: 40,),
              Project(
                title: "Controle de EPI", 
                image: "epi.png", 
                desc: "O projeto Controle de EPIs foi desenvolvido como projeto de área para HSE, área de segurança da Bosch. Seu objetivo era dar ao gestor melhor controle sobre os EPIs dos colaboradores por qual ele é responsável, e possibilitar a visualização do status do EPI por parte do colaborador de linha.", 
                technologies: [
                  Technologies(logo: "react.png"),
                  Technologies(logo: "django.png"),
                  Technologies(logo: "mysql.png"),
                ]
              ),
              SizedBox(width: 60, height: 40,),
              Project(
                title: "PRISMA", 
                image: "prisma.png", 
                desc: "PRISMA é um projeto feito para a reclassificação de ativos da ETS, com o objetivo de facilitar e automatizar a cobrança de outras áreas diante dos custos dos aprendizes, mostrando dashboards e resumos interativos para a gestão da ETS.", 
                technologies: [
                  Technologies(logo: "react.png"),
                  Technologies(logo: "spring.png"),
                  Technologies(logo: "mysql.png"),
                ]
              ),
              SizedBox(width: 60, height: 40,),
          ],
        )  
      ),
    );
  }
}