import 'package:date_field/date_field.dart';
import 'package:flutter/material.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {

  final _formKey = GlobalKey<FormState>();
  final confNameController = TextEditingController();
  final speakerNameController= TextEditingController();
  String selectedConfType = 'talk';
  DateTime selectedConfDate = DateTime.now();

@override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    confNameController.dispose();
    speakerNameController.dispose();

  }



  @override
  Widget build(BuildContext context) {
    return Container(
    child: Form(
      key: _formKey,
      child: Column(
        children:[


              TextFormField(
                decoration : InputDecoration(
                  labelText: 'Nom Conference',
                  hintText: 'Entre le nom de la conference' ,
                  border: OutlineInputBorder(),
                ),
              validator: (value){
                 if(value == null || value.isEmpty){
                  return "Tu dois completer ce texte";

              }return null ;
              },
                controller: confNameController,
              ),
              SizedBox(height:10),
          TextFormField(
            decoration : InputDecoration(
              labelText: 'Nom du speaker',
              hintText: 'Entre le nom du speaker' ,
              border: OutlineInputBorder(),
            ),
            validator: (value){
              if(value == null || value.isEmpty){
                return "Tu dois completer ce texte";

              }return null ;
            },
            controller : speakerNameController,
          ),
          SizedBox(height:10),
              DropdownButtonFormField(
                  items: const [
                    DropdownMenuItem(value:'talk', child: Text("Talk show")),
                    DropdownMenuItem(value:'demo', child: Text("Demo code")),
                    DropdownMenuItem(value:'partner', child: Text("Partner"))
                  ],
                  decoration: InputDecoration(
                    border: OutlineInputBorder()

                  ),
                  value:selectedConfType,
                  onChanged: (value){
                    setState(() {
                      selectedConfType=  value!;
                  });}

              ),
          SizedBox(height:20),
          DateTimeFormField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),

              labelText: 'Enter Date',
            ),
            firstDate: DateTime.now().add(const Duration(days: 10)),
            lastDate: DateTime.now().add(const Duration(days: 40)),
            initialPickerDateTime: DateTime.now().add(const Duration(days: 20)),
            onChanged: (DateTime? value) {
             setState(() {
               selectedConfDate = value!;
             });
            },
          ),
          SizedBox(height:10),
          SizedBox(
                width : double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: (){
                    if(_formKey.currentState!.validate()){
                      final confName=confNameController.text;
                      final speakerName= speakerNameController.text;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Envoi en cours ...."))
                      );
                      FocusScope.of(context).requestFocus(FocusNode());
                      print("Ajout de conf $confName par le spearker $speakerName");
                      print("Type de conference $selectedConfType");
                      print("Date de la Conf $selectedConfDate");
                    }
                  },
                  child : Text('Envoyer')
                ),
              )
            ],
          ),

      )
    );

  }
}
