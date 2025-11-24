// lib/models/fibonacci_stream.dart
// Un Stream genera números de Fibonacci
Stream<BigInt> generarFibonacci(int limite) async* {
  if (limite <= 0) return;

  BigInt a = BigInt.zero;
  BigInt b = BigInt.one;
  int contador = 0;

  while (contador < limite) {
    yield a;
    BigInt next = a + b;
    a = b;
    b = next;
    contador++;
  }
}
