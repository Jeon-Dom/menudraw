import 'package:flutter/material.dart';
import 'package:menudraw/src/pantallaprincipal.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
      routes: {
        '/inicio': (context) => PantallaPrincipal(),
      },
    );
  }
}