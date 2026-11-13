import 'package:flutter/material.dart';
import 'features/layouts/presentation/llistat_curt.dart';
import 'features/layouts/presentation/llistat_llarg.dart';

void main() {
  runApp(MaterialApp(home: Principal()));
}

class Principal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inici')),
      body: Column(
        children: [
          Text('Hola!'),
          ElevatedButton(
            child: Text('Llistat curt'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return LlistatCurt();
                }),
              );
            },
          ),
          ElevatedButton(
            child: Text('Llistat llarg'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return LlistatLlarg();
                }),
              );
            },
          ),
        ],
      ),
    );
  }
}