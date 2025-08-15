import 'dart:io';

int fibMemo(int n, List<int> memo) {
  if (n <= 1) return n;
  if (memo[n] != -1) return memo[n];
  memo[n] = fibMemo(n - 1, memo) + fibMemo(n - 2, memo);
  return memo[n];
}

void main() {
  stdout.write("Nhap so phan tu N: ");
  final input = stdin.readLineSync();
  if (input == null) return;
  final N = int.tryParse(input) ?? 0;

  final memo = List<int>.filled(N + 2, -1);
  memo[0] = 0; memo[1] = 1;

  final sw = Stopwatch()..start();
  int last = 0;
  for (int i = 0; i < N; i++) {
    last = fibMemo(i, memo);
  }
  sw.stop();

  final secs = sw.elapsedMicroseconds / 1e6;
  final secsExp = secs.toStringAsExponential(9); // e-xx

  print("Gia tri cuoi (de quy + DP): $last");
  print("Thoi gian (de quy + DP): $secsExp s");
}
