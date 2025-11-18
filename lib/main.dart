import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});
  

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Atelier 4 - StatefulWidget",
                style: TextStyle(fontSize: 22),
              ),
              
              Text(
                "La valeur du compteur est : $compteur",
                style: TextStyle(fontSize: 22),
              ),
            

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                ElevatedButton(onPressed: () { setState(() { compteur--;});},
                child: const Text("-"),),
                SizedBox(width: 10), 
                ElevatedButton(onPressed: () { setState(() { compteur++;});},
                child: const Text("+"),),
                SizedBox(width: 10),
                ElevatedButton(onPressed: () { setState(() { compteur=0;});},
                child: Text("Réinitialiser"),

              ),
             ],
              ),
            ],
          
          
              ),
              
          ),
        ),
      );
  }
}
