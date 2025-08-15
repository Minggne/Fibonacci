#include <iostream>
#include <vector>
#include <chrono>
#include <iomanip>
using namespace std;
using namespace std::chrono;

// Đệ quy + memoization (quy hoạch động top-down)
long long fib_memo(int n, vector<long long>& memo) {
    if (n <= 1) return n;
    if (memo[n] != -1) return memo[n];
    memo[n] = fib_memo(n - 1, memo) + fib_memo(n - 2, memo);
    return memo[n];
}

int main() {
    int N;
    cout << "Nhap so phan tu N: ";
    if (!(cin >> N)) return 0;

    // Chuẩn bị cache cho memoization
    vector<long long> memo(max(2, N) + 1, -1);
    memo[0] = 0; memo[1] = 1;

    // Đo thời gian chỉ phần tính toán
    auto start = high_resolution_clock::now();

    long long last = 0;
    for (int i = 0; i < N; ++i) {
        last = fib_memo(i, memo);   // đã có cache, mỗi giá trị tính tối đa 1 lần
    }

    auto end = high_resolution_clock::now();
    duration<double> secs = end - start;

    cout << "Gia tri cuoi (de quy + DP): " << last << "\n";
    cout << "Thoi gian (de quy + DP): "
         << scientific << setprecision(9) << secs.count() << " s\n";

    return 0;
}
