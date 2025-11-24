// lib/screens/library_screen.dart
import 'package:flutter/material.dart';
import '../models/library_model.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final Library _library = Library();
  late Member _defaultMember;

  @override
  void initState() {
    super.initState();
    // Inicializar la biblioteca y un miembro por defecto
    _library.addBook(Book('El Quijote', 'Cervantes', 'Q001'));
    _library.addBook(Book('100 Años', 'G. G. Márquez', 'C100'));
    _library.addBook(Book('El Hobbit', 'J.R.R. Tolkien', 'H003'));
    _defaultMember = _library.registerMember('Lector de Prueba');
  }

  void _loanBook(Book book) {
    bool success = _library.loanBook(book.isbn, _defaultMember.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Libro "${book.title}" prestado.'
              : 'ERROR: Libro no disponible o ya prestado.',
        ),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
    setState(() {});
  }

  void _returnBook(Book book) {
    bool success = _library.returnBook(book.isbn, _defaultMember.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Libro "${book.title}" devuelto.'
              : 'ERROR: El libro no está en préstamo.',
        ),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('9. Sistema de Biblioteca')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              'Lector actual: ${_defaultMember.name} (ID: ${_defaultMember.id})',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _library.books.length,
              itemBuilder: (context, index) {
                final book = _library.books[index];
                final isBorrowed = _defaultMember.borrowedBooks.contains(book);

                return ListTile(
                  title: Text(book.title),
                  subtitle: Text('Autor: ${book.author} | ISBN: ${book.isbn}'),
                  trailing: book.isAvailable
                      ? ElevatedButton(
                          onPressed: () => _loanBook(book),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                          ),
                          child: const Text(
                            'Prestar',
                            style: TextStyle(color: Colors.white),
                          ),
                        )
                      : ElevatedButton(
                          onPressed: isBorrowed
                              ? () => _returnBook(book)
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isBorrowed
                                ? Colors.orange
                                : Colors.grey,
                          ),
                          child: Text(
                            isBorrowed ? 'Devolver' : 'Prestado',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                );
              },
            ),
          ),
          _buildReport(),
        ],
      ),
    );
  }

  Widget _buildReport() {
    int available = _library.books.where((b) => b.isAvailable).length;
    int total = _library.books.length;
    int borrowed = total - available;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            '--- Reporte de Disponibilidad ---',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text('Total de libros: $total'),
          Text(
            'Disponibles: $available',
            style: TextStyle(color: available > 0 ? Colors.green : Colors.red),
          ),
          Text(
            'Prestados: $borrowed',
            style: TextStyle(color: borrowed > 0 ? Colors.orange : Colors.grey),
          ),
        ],
      ),
    );
  }
}
