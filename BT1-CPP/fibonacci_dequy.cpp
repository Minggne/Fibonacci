#include <iostream>
#include <chrono>
#include <iomanip>
using namespace std;
using namespace std::chrono;

long long fibonacci_recursive(int n) {
    if (n <= 1) return n;
    return fibonacci_recursive(n - 1) + fibonacci_recursive(n - 2);
}

int main() {
    int N;
    cout << "Nhap so phan tu N: ";
    if (!(cin >> N)) return 0;

    // Đo thời gian: chỉ tính phần tính toán, không in trong lúc đo
    auto start = high_resolution_clock::now();
    long long last = 0;
    for (int i = 0; i < N; ++i) {
        last = fibonacci_recursive(i);
    }
    auto end = high_resolution_clock::now();

    duration<double> secs = end - start;

    cout << "Gia tri cuoi (de quy): " << last << "\n";
    cout << "Thoi gian (de quy): "
         << scientific << setprecision(9) << secs.count() << " s\n";

    return 0;
}
