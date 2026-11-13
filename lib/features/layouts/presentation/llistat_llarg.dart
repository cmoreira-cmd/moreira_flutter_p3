import 'package:flutter/material.dart';

class UsuariLlarg {
  String nom;
  String correu;

  UsuariLlarg(this.nom, this.correu);
}

class LlistatLlarg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<UsuariLlarg> usuaris = [];
    for (int i = 0; i < 100; i++) {
      usuaris.add(UsuariLlarg('Usuari ' + i.toString(), 'usuari' + i.toString() + '@mail.com'));
    }

    return Scaffold(
      appBar: AppBar(title: Text('Llistat llarg')),
      body: ListView.builder(
        itemCount: usuaris.length,
        itemBuilder: (context, i) {
          return Card(
            child: Column(
              children: [
                Text('Nom: ' + usuaris[i].nom),
                Text('Correu: ' + usuaris[i].correu),
              ],
            ),
          );
        },
      ),
    );
  }
}