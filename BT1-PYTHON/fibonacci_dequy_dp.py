# -*- coding: utf-8 -*-
# fibonacci_dequy_dp.py
import sys, time

def fib_memo(n: int, memo):
    if n <= 1:
        return n
    if memo[n] != -1:
        return memo[n]
    memo[n] = fib_memo(n - 1, memo) + fib_memo(n - 2, memo)
    return memo[n]

def main():
    try:
        N_str = sys.stdin.readline().strip()
        N = int(N_str)
    except Exception:
        return

    memo = [-1] * (max(2, N) + 1)
    memo[0] = 0
    memo[1] = 1

    start = time.perf_counter()
    last = 0
    for i in range(N):
        last = fib_memo(i, memo)
    end = time.perf_counter()
    secs = end - start

    print(f"Gia tri cuoi (de quy + DP): {last}")
    print(f"Thoi gian (de quy + DP): {secs:.9e} s")

if __name__ == "__main__":
    main()
