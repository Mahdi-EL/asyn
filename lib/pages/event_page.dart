import 'package:flutter/material.dart';// IMPORTER LE MATERIAL
//Liste Dynamique
class EventPage extends StatefulWidget {
  const EventPage ({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  final events = [
    {//  mot       valeur            type dictionnaire
        "speaker":"Lior chamla",
            "date": "13h à 14h",
        "subject" : "Le code legacy",
        "avatar":"lior"
    },
    {//  mot       valeur            type dictionnaire
      "speaker":"Ali",
      "date": "13h à 14h",
      "subject" : "Le code legacy",
      "avatar":"damien"
    },
    {//  mot       valeur            type dictionnaire
      "speaker":"Adam",
      "date": "13h à 14h",
      "subject" : "Le code legacy",
      "avatar":"defendintelligence"
    }
  ]; // c'est une liste qui changera pas lors de l'exécution
  @override
  Widget build(BuildContext context) {
    return
      Center(//ici on a supprimer le Scaffold afin de pouvoir mettre un seul pour tous les pages
      child: ListView.builder (//un ListView est généralement utilisé pour afficher des listes dynamiques,ce qui necessite un builder à  et une seule  card sinon on aura une liste statique1
        itemCount:events.length,//on calcule la taille de notre liste
        itemBuilder: (context,index) {
          final event = events[index];// ON prend l'element d'indice index
          final avatar =event['avatar']; // on récupére la cle de l'elt ayant le mot avatar
          final speaker =event['speaker'];
          final date = event['date'];
          final subject = event ['subject'];
          return Card(// la creation d'un bloc de tache
              child : ListTile(//C’est un widget prêt à l’emploi pour créer une ligne dans une liste avec
                leading : Image.asset("assets/images/$avatar.jpg"),//la photo
                title: Text("$speaker($date)"), //Le titre de la tache
                subtitle: Text('$subject'), //la description de la tache
                trailing: Icon(Icons.more_vert), // ajouter les 3 points de modification dans la fin de la tache
              )
          );
        },

      ),
    )


      /*Scaffold(//page d'acceuil cree le support notre page
      appBar: AppBar(//CREATION D UNE BAR AU DESSUS DANS NOTRE PAGE
        title: Text ("MahdiEL BICHARI  Planning"),

      ),
      body:Center(
        child: ListView.builder (//un ListView est généralement utilisé pour afficher des listes dynamiques,ce qui necessite un builder à  et une seule  card sinon on aura une liste statique1
              itemCount:events.length,//on calcule la taille de notre liste
              itemBuilder: (context,index) {
                final event = events[index];// ON prend l'element d'indice index
                final avatar =event['avatar']; // on récupére la cle de l'elt ayant le mot avatar
                final speaker =event['speaker'];
                final date = event['date'];
                final subject = event ['subject'];

          return Card(// la creation d'un bloc de tache
              child : ListTile(//C’est un widget prêt à l’emploi pour créer une ligne dans une liste avec
                leading : Image.asset("assets/images/$avatar.jpg"),//la photo
                title: Text("$speaker($date)"), //Le titre de la tache
                subtitle: Text('$subject'), //la description de la tache
                trailing: Icon(Icons.more_vert), // ajouter les 3 points de modification dans la fin de la tache

              )
          );
          },

        ),
      ),

    )*/;
  }

}



/*    C est une Liste Dynamique
class EventPage extends StatelessWidget {
  const EventPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(//page d'acceuil cree le support notre page
      appBar: AppBar(//CREATION D UNE BAR AU DESSUS DANS NOTRE PAGE
        title: Text ("MahdiEL BICHARI  Planning"),

      ),
      body:Center(
        child: ListView (//un ListView est généralement utilisé pour afficher des listes dynamiques,ce qui necessite un builder et une seule  card sinon on aura une liste statique1
          //Liste statique 🧱
          // → Les éléments sont fixés une fois pour toutes
          // → Tu dois modifier le code pour changer la liste
          //
          // Liste dynamique 🔄
          // → Les éléments peuvent changer pendant l’exécution
          // → Ils viennent souvent d’une liste de données (variable, API, etc.)
          children: [// liste d'enfants
            Card(// la creation d'un bloc de tache
              child : ListTile(//C’est un widget prêt à l’emploi pour créer une ligne dans une liste avec
                leading : FlutterLogo(size: 56.0),//la photo de l icon
                title: Text('To_line ListTile'), //Le titre de la tache
                subtitle: Text('Here is a second line'), //la description de la tache
                trailing: Icon(Icons.info), // ajouter les 3 points de modification dans la fin de la tache

              )
            ),
            Card(// la creation d'un bloc de tache
                child : ListTile(//C’est un widget prêt à l’emploi pour créer une ligne dans une liste avec
                  leading : Image.asset("assets/images/damien.jpg"),//la photo
                  title: Text('To_line ListTile'), //Le titre de la tache
                  subtitle: Text('Here is a second line'), //la description de la tache
                  trailing: Icon(Icons.more_vert), // ajouter les 3 points de modification dans la fin de la tache

                )
            ),

          ]
        ),
      ),

    );
  }
  */
