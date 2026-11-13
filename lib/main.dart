import 'package:flutter/material.dart';
import 'features/navigation/home_screen.dart';
import 'features/navigation/menu_lateral.dart';


void main() {
  runApp(MaterialApp(home: Principal()));
}

class Principal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Carregant dades...')),
      body: Column(
        children: [
          ElevatedButton(
            child: Text('Accedeix als llistats'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SideNavScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}