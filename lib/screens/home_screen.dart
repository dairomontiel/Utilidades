// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'shopping_cart_screen.dart';
import 'fibonacci_screen.dart';
import 'inheritance_screen.dart';
import 'library_screen.dart';
import 'api_simulator_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dart Exercises (Ej. 6 al 10)'),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          _buildExerciseTile(
            context,
            '6. Carrito de Compras (POO)',
            const ShoppingCartScreen(),
            Colors.red,
          ),
          _buildExerciseTile(
            context,
            '7. Generador Fibonacci (Stream)',
            const FibonacciScreen(),
            Colors.green,
          ),
          _buildExerciseTile(
            context,
            '8. Gestor de Estudiantes (Herencia)',
            const InheritanceScreen(),
            Colors.blue,
          ),
          _buildExerciseTile(
            context,
            '9. Sistema de Biblioteca (Clases)',
            const LibraryScreen(),
            Colors.orange,
          ),
          _buildExerciseTile(
            context,
            '10. Simulador de API (Future/Async)',
            const ApiSimulatorScreen(),
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseTile(
    BuildContext context,
    String title,
    Widget screen,
    Color color,
  ) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(Icons.code, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
      ),
    );
  }
}
