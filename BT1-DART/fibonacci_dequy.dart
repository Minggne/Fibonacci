import 'dart:io';

int fibonacciRecursive(int n) {
  if (n <= 1) return n;
  return fibonacciRecursive(n - 1) + fibonacciRecursive(n - 2);
}

void main() {
  stdout.write("Nhap so phan tu N: ");
  final input = stdin.readLineSync();
  if (input == null) return;
  final N = int.tryParse(input) ?? 0;

  final sw = Stopwatch()..start();
  int last = 0;
  for (int i = 0; i < N; i++) {
    last = fibonacciRecursive(i);
  }
  sw.stop();

  final secs = sw.elapsedMicroseconds / 1e6;
  final secsExp = secs.toStringAsExponential(9); // e-xx

  print("Gia tri cuoi (de quy): $last");
  print("Thoi gian (de quy): $secsExp s");
}
