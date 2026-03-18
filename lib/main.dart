import 'package:asyn/pages/add_event_page.dart';
import 'package:asyn/pages/event_page.dart';
import 'package:asyn/pages/home_page.dart';
import 'package:flutter/material.dart';// IMPORTER LE MATERIAL
import 'package:flutter_svg/flutter_svg.dart';
void main() {
  runApp(const MyApp());//DEMARER NOTRE APPLI FLUTTER
}
// STATELESS  WIDGET C EST UNE PAGE STATIC SERT SEULEMENT POUR L AFFICHAGE PAS D INTERACTION
// STATEFULL WIDGET C EST UNE PAGE DYNAMIQUE SERT A INTERAGIR AVEC L UTILISATEUR

 // const MyApp({super.key}); //constructeur

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;
  setCurrentIndex(int index){
    setState(() {
      _currentIndex = index;

    });
  }


  @override
  Widget build(BuildContext context) {
    //assembler les éléments qui sont à l 'intérieur

    return MaterialApp( // UTILISER LE PACKAGE QU ON VIENT DE IMPORTER
      home: Scaffold(
          appBar: AppBar(
            title: [
              Text("Acceuil"),
              Text("Liste des conferences"),
              Text("Formulaire"),
            ][_currentIndex],
          ),
          body: [
            HomePage(),
            EventPage(),
            AddEventPage()
          ][_currentIndex],
          bottomNavigationBar: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) => setCurrentIndex(index),//permet la selection entre les bottons au dessous de l écran
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.green,
              unselectedItemColor: Colors.grey,
              iconSize: 32,
              elevation: 10,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Accueil'
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.calendar_month),
                    label: 'Planning'
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.add),
                    label: 'Ajout'
                ),

              ]
          )
      ),

    );
  }


}
