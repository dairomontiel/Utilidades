// lib/screens/inheritance_screen.dart
import 'package:flutter/material.dart';
import '../models/inheritance_model.dart';

class InheritanceScreen extends StatefulWidget {
  const InheritanceScreen({super.key});

  @override
  State<InheritanceScreen> createState() => _InheritanceScreenState();
}

class _InheritanceScreenState extends State<InheritanceScreen> {
  final Classroom _classroom = Classroom();

  @override
  void initState() {
    super.initState();
    // Inicializar con algunos miembros de ejemplo
    _classroom.addMember(Student('Ana Pérez', 20, 'Informática'));
    _classroom.addMember(Teacher('Dr. López', 45, ['Dart', 'Flutter']));
    _classroom.addMember(Student('Carlos Ruiz', 22, 'Diseño'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('8. Gestor de Estudiantes (Herencia)')),
      body: ListView.builder(
        itemCount: _classroom.members.length,
        itemBuilder: (context, index) {
          final person = _classroom.members[index];

          IconData icon;
          Color color;
          String role;

          if (person is Student) {
            icon = Icons.school;
            color = Colors.blue;
            role = 'Estudiante';
          } else if (person is Teacher) {
            icon = Icons.work;
            color = Colors.red;
            role = 'Profesor';
          } else {
            icon = Icons.person;
            color = Colors.grey;
            role = 'Persona';
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            elevation: 2,
            child: ListTile(
              leading: Icon(icon, color: color, size: 40),
              title: Text(
                person.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(person.greet()), // Método polimórfico
              trailing: Chip(label: Text(role)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addDefaultMember,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addDefaultMember() {
    setState(() {
      if (_classroom.members.length % 2 == 0) {
        _classroom.addMember(Student('Nuevo Estudiante', 18, 'Desconocido'));
      } else {
        _classroom.addMember(Teacher('Nuevo Profesor', 30, ['Matemáticas']));
      }
    });
  }
}
