import 'package:_ma_premiere_app/main.dart';
import 'package:flutter/material.dart';
import 'liste_page.dart';
import 'login_page.dart'; 
class MyDrawer extends StatelessWidget {
const MyDrawer({super.key});
@override
Widget build(BuildContext context) {
return Drawer(
child: ListView(
children: [ ListTile(
leading: const Icon(Icons.home, color: Colors.lightGreen),
title: const Text('Accueil'),
onTap: () => Navigator.pop(context),
),
ListTile(
leading: const Icon(Icons.movie, color: Colors.lightGreen),
title: const Text('Animé'),
onTap: () {
Navigator.pop(context);
Navigator.push(
context,
MaterialPageRoute(builder: (context) =>  ListePage())
);
},
),
const Divider(),
ListTile(
leading: const Icon(Icons.logout, color: Colors.red),
title: const Text('Déconnexion'),
onTap: (){
  prefs.remove('connecte');
}
),
const DrawerHeader(
child: Center(
child: CircleAvatar(
radius: 50,
backgroundImage: AssetImage('assets/images/avatar1.png'),
),
),
),
],
),
);
}
}