// lib/models/inheritance_model.dart
class Person {
  String name;
  int age;
  Person(this.name, this.age);

  String greet() => 'Hola, mi nombre es $name.';
}

class Student extends Person {
  String major;
  Student(String name, int age, this.major) : super(name, age);

  @override
  String greet() => 'Estudiante de $major.';
}

class Teacher extends Person {
  List<String> subjects;
  Teacher(String name, int age, this.subjects) : super(name, age);

  @override
  String greet() => 'Profesor de ${subjects.join(', ')}. Tengo $age años.';
}

class Classroom {
  final List<Person> members = [];
  void addMember(Person person) => members.add(person);
}
