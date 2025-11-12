import 'package:flutter/material.dart';
import 'package:formulario_ej31/PantallaFormulario.dart';
import 'package:formulario_ej31/PantallaResultado.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Formulario con validaciones',
      routes: {
        '/': (context) => Pantallaformulario(),
        '/resultado': (context) => Pantallaresultado()
      },
      initialRoute: '/',
    );
  }
}
