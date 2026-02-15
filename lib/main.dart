import 'package:flutter/material.dart';
import 'screens/menu_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Quitamos la etiqueta de debug para que se vea pro
      title: 'Quiz de Erick',
      theme: ThemeData(
        // Usamos colores azules fuertes como en la calculadora
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 13, 32, 72)),
        useMaterial3: true,
      ),
      home: const MenuTemas(), // La app empieza directo en el menú de temas
    );
  }
}