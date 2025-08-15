// Chạy: & "D:\flutter\bin\cache\dart-sdk\bin\dart.exe" .\run_bench.dart
import 'dart:convert';
import 'dart:io';
import 'dart:math';

const String csvPath = "result_fib.csv";
const int maxN = 10000;
const int maxRecN = 50;

// Dùng đúng dart.exe hiện tại (tránh wrapper cần Git)
final String dartExe = Platform.resolvedExecutable;

/// Gọi file Dart con với N và trích thời gian dạng e-xx
Future<String> getTimeFromDart(String fileName, int N) async {
  try {
    final p = await Process.start(dartExe, [fileName], runInShell: true);
    p.stdin.writeln(N.toString());
    await p.stdin.close();

    final out = await p.stdout.transform(utf8.decoder).join();
    final err = await p.stderr.transform(utf8.decoder).join();

    // Chỉ bắt số khoa học e-xx/E-xx trước ' s'
    final primary = RegExp(
      r'(?:Thoi|Thời)\s*gian.*?:\s*([0-9]+(?:\.[0-9]+)?(?:[eE][+\-]?\d+))\s*s\b',
      caseSensitive: false,
    );
    final fallback = RegExp(
      r'([0-9]+(?:\.[0-9]+)?(?:[eE][+\-]?\d+))\s*s\b',
    );

    String? val;
    for (final line in const LineSplitter().convert(out)) {
      final m1 = primary.firstMatch(line);
      if (m1 != null) { val = m1.group(1); break; }
      final m2 = fallback.firstMatch(line);
      if (m2 != null) { val = m2.group(1); break; }
    }
    if (val != null) return val!;

    // Debug nếu không match
    stderr.writeln('[NO MATCH] $fileName output:\n$out');
    if (err.trim().isNotEmpty) stderr.writeln('[stderr $fileName] $err');
    return "";
  } catch (e) {
    stderr.writeln('Loi chay $fileName voi N=$N: $e');
    return "";
  }
}

List<int> buildNs(int limit) {
  final rand = Random();
  final ns = <int>[];
  int n = 1;
  while (n <= limit) {
    ns.add(n);
    if (n <= 10) {
      n += 1;                 // bước 1..10
    } else {
      n += rand.nextInt(10) + 1; // sau đó 1..10 ngẫu nhiên
    }
  }
  return ns;
}

Future<void> main() async {
  const recFile  = 'fibonacci_dequy.dart';
  const dpFile   = 'fibonacci_dequy_dp.dart';
  const loopFile = 'fibonacci_vonglap.dart';

  final Ns = buildNs(maxN);
  final sink = File(csvPath).openWrite(encoding: utf8);
  sink.writeln("N,rec(s),loop(s),dp(s)");

  for (final N in Ns) {
    String rec = "";
    if (N <= maxRecN) rec = await getTimeFromDart(recFile, N);
    final loop = await getTimeFromDart(loopFile, N);
    final dp   = await getTimeFromDart(dpFile, N);

    sink.writeln("$N,$rec,$loop,$dp");
    stdout.writeln("Done N=$N  rec=$rec  loop=$loop  dp=$dp");
  }

  await sink.flush();
  await sink.close();
  stdout.writeln("Hoan thanh! Ket qua luu tai: $csvPath");
}
