// lib/screens/api_simulator_screen.dart
import 'package:flutter/material.dart';
import '../models/api_simulator.dart';

class ApiSimulatorScreen extends StatefulWidget {
  const ApiSimulatorScreen({super.key});

  @override
  State<ApiSimulatorScreen> createState() => _ApiSimulatorScreenState();
}

class _ApiSimulatorScreenState extends State<ApiSimulatorScreen> {
  final ApiSimulator _api = ApiSimulator();
  final TextEditingController _userIdController = TextEditingController(
    text: '123',
  );
  String _log = 'Listo para simular API...';
  bool _isLoading = false;

  Future<void> _simulateWorkflow() async {
    final userId = _userIdController.text.trim();
    if (userId.isEmpty) {
      setState(() => _log = 'Introduce un ID de usuario.');
      return;
    }

    setState(() {
      _log = 'Iniciando simulación para ID: $userId...';
      _isLoading = true;
    });

    try {
      // 1. Obtener datos del usuario
      _log += '\n\n-> 1. Llamando fetchUserData...';
      String userData = await _api.fetchUserData(userId);
      _log += '\n✅ Usuario obtenido: $userData';

      // 2. Obtener posts
      _log += '\n\n-> 2. Llamando fetchPosts...';
      String postsData = await _api.fetchPosts(userId);
      _log += '\n✅ Posts obtenidos: $postsData';

      // 3. Obtener comentarios para el primer post (ID 101)
      _log += '\n\n-> 3. Llamando fetchComments...';
      String commentsData = await _api.fetchComments(101);
      _log += '\n✅ Comentarios obtenidos: $commentsData';

      _log += '\n\n--- Flujo COMPLETADO ---';
    } catch (e) {
      // Manejo de error con try-catch
      _log += '\n\n❌ ERROR DETECTADO: ${e.toString()}';
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('10. Simulador de API (Async)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _userIdController,
              decoration: const InputDecoration(
                labelText: 'ID de Usuario (prueba 123 o 404)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _simulateWorkflow,
              icon: _isLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_download),
              label: Text(_isLoading ? 'Cargando...' : 'Iniciar Simulación'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _log,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      color: _log.contains('ERROR') ? Colors.red : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
