// lib/models/library_model.dart
class Book {
  String title;
  String author;
  String isbn;
  bool isAvailable;
  Book(this.title, this.author, this.isbn, {this.isAvailable = true});
}

class Member {
  int id;
  String name;
  final List<Book> borrowedBooks = [];
  Member(this.id, this.name);
}

class Library {
  final List<Book> _books = [];
  final List<Member> _members = [];
  int _nextMemberId = 1;

  List<Book> get books => _books;
  List<Member> get members => _members;

  void addBook(Book book) => _books.add(book);

  Member registerMember(String name) {
    Member member = Member(_nextMemberId++, name);
    _members.add(member);
    return member;
  }

  bool loanBook(String isbn, int memberId) {
    try {
      Book book = _books.firstWhere((b) => b.isbn == isbn);
      Member member = _members.firstWhere((m) => m.id == memberId);

      if (book.isAvailable) {
        book.isAvailable = false;
        member.borrowedBooks.add(book);
        return true;
      }
      return false; // No disponible
    } catch (e) {
      return false; // Error al encontrar libro/miembro
    }
  }

  bool returnBook(String isbn, int memberId) {
    try {
      Member member = _members.firstWhere((m) => m.id == memberId);
      Book book = member.borrowedBooks.firstWhere((b) => b.isbn == isbn);

      book.isAvailable = true;
      member.borrowedBooks.remove(book);
      return true;
    } catch (e) {
      return false;
    }
  }
}
