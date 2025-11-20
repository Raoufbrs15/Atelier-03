import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {

    return  MaterialApp(
      title: "Widgets de base",
      home: Scaffold(
        //Pour personaliser le header : 
        appBar: AppBar(
        title: Text('Atelier 2'),
        centerTitle: true,
        toolbarHeight: 55,
        backgroundColor: Colors.blueAccent,
        ),
        
        body: Container(
          
         alignment: Alignment.topCenter,
         child: Column(
          children: [
         SizedBox(height: 20),
        Text('Bienvenue dans cet atelier !', 
        style: TextStyle(
          fontSize: 24,
          color: Colors.blueAccent,
        ),
            ),

           //charger un lien dans net
            SizedBox( height: 20),
            Image.network('https://picsum.photos/200' ,width: 200),

            SizedBox(height: 20),
            Text('Découvrez comment construire une interface simple et élégante.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),),


             //Manipulation des deferent button 
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {print("Tu as cliquer pour savoir plus ");},
                 child:Text("Commancer ")),
                OutlinedButton(onPressed: (){print("tu as cliquer");},
                 child: Text("En savoir"))
              ],

            )
           






        
          ],







         ),
         ),
      ),
    );
  }
}
