// lib/screens/fibonacci_screen.dart
import 'package:flutter/material.dart';
import '../models/fibonacci_stream.dart';

class FibonacciScreen extends StatefulWidget {
  const FibonacciScreen({super.key});

  @override
  State<FibonacciScreen> createState() => _FibonacciScreenState();
}

class _FibonacciScreenState extends State<FibonacciScreen> {
  int _limit = 10;
  List<BigInt> _fibonacciNumbers = [];

  void _generateFibonacci() async {
    setState(() {
      _fibonacciNumbers = [
        BigInt.from(0),
      ]; // Reset y mostrar primer valor inmediatamente
    });

    // Usamos el Stream para generar los números de forma asíncrona
    await for (var num in generarFibonacci(_limit)) {
      if (mounted) {
        setState(() {
          // Reemplaza el 0 inicial si es necesario, o solo añade
          if (_fibonacciNumbers.length == 1 && num == BigInt.zero) {
            _fibonacciNumbers[0] = num;
          } else {
            _fibonacciNumbers.add(num);
          }
        });
      }
    }
    // El Stream genera el 0 dos veces si el límite es > 1,
    // lo ajustamos para mostrar solo los valores únicos generados.
    if (_fibonacciNumbers.length > 2 &&
        _fibonacciNumbers[0] == BigInt.zero &&
        _fibonacciNumbers[1] == BigInt.zero) {
      _fibonacciNumbers.removeAt(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('7. Generador de Fibonacci (Stream)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Límite de números (actual: $_limit)',
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                final int? newLimit = int.tryParse(value);
                if (newLimit != null && newLimit > 0) {
                  _limit = newLimit;
                }
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generateFibonacci,
              child: const Text('Generar Secuencia'),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: _fibonacciNumbers.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(_fibonacciNumbers[index].toString()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
