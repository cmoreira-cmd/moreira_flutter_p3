import 'package:flutter/material.dart';

class Usuaris {
  String nom;
  String email;

  Usuaris(this.nom, this.email);
}

class LlistatCurt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Usuaris> usuaris = [];
    usuaris.add(Usuaris('Anna', 'anna@mail.com'));
    usuaris.add(Usuaris('Pere', 'pere@mail.com'));
    usuaris.add(Usuaris('Joan', 'joan@mail.com'));

    List<Widget> targetes = [];
    for (int i = 0; i < usuaris.length; i++) {
      targetes.add(
        Card(
          child: Column(
            children: [
              Text('Nom: ' + usuaris[i].nom),
              Text('Correu: ' + usuaris[i].email),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Llistat curt')),
      body: ListView(children: targetes),
    );
  }
}