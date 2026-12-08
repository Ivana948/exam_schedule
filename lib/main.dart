//main() ja startuva aplikacijata, MyApp ja postavuva temata (boja) i ekranite
//routes: '/' e pocetniot ekran so listata, '/details' e detalniot pregled

import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue.shade200),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'Распоред за испити - 233167'),
        '/details': (context) => const DetailsPage(),
      },
    );
  }
}