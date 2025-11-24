// lib/models/api_simulator.dart
import 'dart:async';

class ApiSimulator {
  Future<String> fetchUserData(String userId) async {
    await Future.delayed(Duration(seconds: 1));
    if (userId == '404') {
      throw Exception('Error 404: Usuario no encontrado.');
    }
    return '{"id": "$userId", "username": "user_$userId", "status": "online"}';
  }

  Future<String> fetchPosts(String userId) async {
    await Future.delayed(Duration(milliseconds: 700));
    if (userId == '999') {
      throw Exception('Error de permisos: No hay posts.');
    }
    return '[{"id": 101, "title": "Primer post"}, {"id": 102, "title": "Segundo post"}]';
  }

  Future<String> fetchComments(int postId) async {
    await Future.delayed(Duration(milliseconds: 400));
    return '[{"id": 1001, "text": "Comentario de prueba"}]';
  }
}
