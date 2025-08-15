# -*- coding: utf-8 -*-
# fibonacci_dequy.py
import sys, time

def fib_rec(n: int) -> int:
    if n <= 1:
        return n
    return fib_rec(n - 1) + fib_rec(n - 2)

def main():
    try:
        N_str = sys.stdin.readline().strip()
        N = int(N_str)
    except Exception:
        return

    start = time.perf_counter()
    last = 0
    for i in range(N):
        last = fib_rec(i)
    end = time.perf_counter()
    secs = end - start

    print(f"Gia tri cuoi (de quy): {last}")
    print(f"Thoi gian (de quy): {secs:.9e} s")

if __name__ == "__main__":
    main()
