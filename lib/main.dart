import 'package:flutter/material.dart';
import 'package:todo_list_app/screens/home_screen.dart'; // Importe a nova tela!

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lista de Tarefas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      // Agora a tela principal é a nossa HomeScreen!
      home: const HomeScreen(),
    );
  }
}
