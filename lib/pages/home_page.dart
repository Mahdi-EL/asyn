import 'package:flutter/material.dart';// IMPORTER LE MATERIAL
import 'package:flutter_svg/flutter_svg.dart';

import 'event_page.dart';



// les nouvelles classes sont crées ici










//ON A CREE UNE NOUVELLE CLASS POUR LA HOME PAGE AFIN DE BIEN ORGANISER NOTRE CDDE
class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return  // corps de notre page il faillait qu on met Scaffold ici mais on la supprimmer afin d'utiliser qu'un seule Scaffold
      Center(// Centrer notre text et center peut centrer qu'un seul élément
          child://mettre un composant
          // on peut le regrouper soit dans "sous composant" une ligne "l un a cote de l autre" et colonne "si on veut l'un au dessous de l'autre" cheat code = alt+Entrer
          Column(
            mainAxisAlignment: MainAxisAlignment.center,//centre tous les éléments de notre colonne
            children: [
              Image.asset("assets/images/minia.png"),//dans le cas d'une image png
              /*Dans le cas d'une image svg
              SvgPicture.asset(
                "assets/images/logo.svg",
                color: Colors.blue,

              ), //SvgPicture.asset
              */
              Text(
                "Bienvenue",
                style: TextStyle(
                    fontSize: 42, // la taille du texte
                    fontFamily: 'Poppins'// le type d'écriture
                ),
              ),
              Text(
                  "Salon virtuel de l'information DFGKLDFGJGFDKLGJFD.",
                  style: TextStyle(
                    fontSize: 24,
                  ),
                  textAlign: TextAlign.center //pour forcer le texte d 'étre au centre de l'écran


              ),
              Padding(padding: EdgeInsets.only(top:20)),//crée l'espacement entre le botton et le texte de tel facon un décalage vertical
              ElevatedButton.icon(

                style: ButtonStyle(//pour choisir le style de notre botton
                    padding: MaterialStatePropertyAll(EdgeInsets.all(20)),// espacement entre le texte à lintérieur du botton et le cadre du botton
                    backgroundColor: MaterialStatePropertyAll(Colors.green)// la couleur du bloc
                ),
                onPressed:() {//Permet le passage de la page home vers la page Event et vis versa
                  Navigator.push(
                      context,
                      PageRouteBuilder(
                          pageBuilder: (_,__,___) => EventPage()
                      )
                  );
                } , // l action faite aprés avoir clicker sur le botton
                label: Text("Afficher le planning",   // le teste ecrit dans le botton  le child se tranforme en lable lorque on utilise le botton
                    style: TextStyle(
                        fontSize: 20 // Taille du texte
                    )
                ),
                icon: Icon(Icons.calendar_month),// si on veut ajouter un emoji de calendrier
              )
            ],
          )
      );
  }
}
