import 'package:flutter/material.dart';
import '../Forms/Form1.dart';

class PerfilScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FormValidationScreen()),
      );
    });
    return Scaffold(
      appBar: AppBar(
        title: Text("Perfil"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Text("Pantalla de perfil"),
      ),
      
    );
  }
  
}
