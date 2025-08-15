# -*- coding: utf-8 -*-
# fibonacci_vonglap.py
import sys, time

def main():
    try:
        N_str = sys.stdin.readline().strip()
        N = int(N_str)
    except Exception:
        return

    start = time.perf_counter()
    f1, f2, last = 0, 1, 0
    for i in range(N):
        last = f1
        f1, f2 = f2, f1 + f2
    end = time.perf_counter()
    secs = end - start

    print(f"Gia tri cuoi (vong lap): {last}")
    print(f"Thoi gian (vong lap): {secs:.9e} s")

if __name__ == "__main__":
    main()
