import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  double largura = 100;
  double altura = 100;
  MyApp({super.key});

  ///por criamos um atributo , MyApp não pode ter a palavra "Const" MyApp.

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Container(
        ///temos os Child onde colocaremos uma row
        ///como ja temos um child, temos que criar children.
        ///children é uma array
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          /// STRETCH faz ocupar toda a tela
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Container(color: Colors.red[200], width: largura, height: altura),
            Container(
              color: const Color.fromARGB(255, 154, 239, 236),
              width: largura,
              height: altura,
            ),
            Container(
              color: const Color.fromARGB(255, 154, 160, 239),
              width: largura,
              height: altura,
            ),

           
          ],
        ),
      ),
    );
  }
}