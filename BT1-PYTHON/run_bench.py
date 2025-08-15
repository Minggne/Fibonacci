# -*- coding: utf-8 -*-
# run_bench.py
# Benchmark kiểu run_bench.ps1 nhưng dùng Python:
# - chạy 3 file Python trong cùng thư mục
# - bơm N vào stdin
# - regex bắt thời gian dạng "e-xx"
# - sinh dãy N: 1..10 bước 1, sau đó bước ngẫu nhiên 1..10
# - ghi CSV: result_fib.csv

import csv
import random
import re
import subprocess
import sys

CSV_PATH = "result_fib.csv"
MAX_N = 10000
MAX_REC_N = 50

PY_EXE = sys.executable  # dùng đúng interpreter hiện tại

# Chỉ nhận số dạng khoa học e-xx/E-xx
TIME_PATTERN_PRIMARY = re.compile(
    r"(?:Thoi|Thời)\s*gian.*?:\s*([0-9]+(?:\.[0-9]+)?(?:[eE][+\-]?\d+))\s*s\b",
    re.IGNORECASE,
)
TIME_PATTERN_FALLBACK = re.compile(
    r"([0-9]+(?:\.[0-9]+)?(?:[eE][+\-]?\d+))\s*s\b"
)

def get_time_from_py(script_name: str, N: int) -> str:
    try:
        proc = subprocess.Popen(
            [PY_EXE, script_name],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        out, err = proc.communicate(f"{N}\n", timeout=300)

        for line in out.splitlines():
            m1 = TIME_PATTERN_PRIMARY.search(line)
            if m1:
                return m1.group(1)
            m2 = TIME_PATTERN_FALLBACK.search(line)
            if m2:
                return m2.group(1)

        if err.strip():
            sys.stderr.write(f"[stderr {script_name}] {err}\n")
        return ""
    except Exception as e:
        sys.stderr.write(f"Loi chay {script_name} voi N={N}: {e}\n")
        return ""

def build_Ns(limit: int):
    ns = []
    n = 1
    while n <= limit:
        ns.append(n)
        if n <= 10:
            n += 1
        else:
            n += random.randint(1, 10)
    return ns

def main():
    rec_file = "fibonacci_dequy.py"
    dp_file = "fibonacci_dequy_dp.py"
    loop_file = "fibonacci_vonglap.py"

    Ns = build_Ns(MAX_N)

    with open(CSV_PATH, "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["N", "rec(s)", "loop(s)", "dp(s)"])

        for N in Ns:
            rec = ""
            if N <= MAX_REC_N:
                rec = get_time_from_py(rec_file, N)

            loop = get_time_from_py(loop_file, N)
            dp = get_time_from_py(dp_file, N)

            writer.writerow([N, rec, loop, dp])
            print(f"Done N={N}  rec={rec}  loop={loop}  dp={dp}")

    print(f"Hoan thanh! Ket qua luu tai: {CSV_PATH}")

if __name__ == "__main__":
    main()
