import 'package:flutter/material.dart';
import '../layouts/presentation/llistat_llarg.dart';
import '../layouts/presentation/llistat_curt.dart';
import 'home_screen.dart';


class SideNavScreen extends StatefulWidget {
  const SideNavScreen({super.key});

  @override
  State<SideNavScreen> createState() => _SideNavScreenState();
}

class _SideNavScreenState extends State<SideNavScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú lateral'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 60,
              child: DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                child: Text("Menú"),
              ),
            ),
           
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.pop(context); 
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => HomeMenuLateralScreen(),
                  ),
                );              },
            ),

            ListTile(
              leading: Icon(Icons.list),
              title: Text("Llistat curt"),
              onTap: () {
                Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return LlistatCurt();
                }),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text("Llistat llarg"),
              onTap: () {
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
      ),
    );
  }
}