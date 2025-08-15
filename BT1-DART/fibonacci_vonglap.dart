import 'dart:io';

void main() {
  stdout.write("Nhap so phan tu N: ");
  final input = stdin.readLineSync();
  if (input == null) return;
  final N = int.tryParse(input) ?? 0;

  final sw = Stopwatch()..start();
  int f1 = 0, f2 = 1, last = 0;
  for (int i = 0; i < N; i++) {
    last = f1;
    final next = f1 + f2;
    f1 = f2;
    f2 = next;
  }
  sw.stop();

  final secs = sw.elapsedMicroseconds / 1e6;
  final secsExp = secs.toStringAsExponential(9); // e-xx

  print("Gia tri cuoi (vong lap): $last");
  print("Thoi gian (vong lap): $secsExp s");
}
