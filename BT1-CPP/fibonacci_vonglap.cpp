#include <iostream>
#include <chrono>
#include <iomanip>
using namespace std;
using namespace std::chrono;

int main() {
    int N;
    cout << "Nhap so phan tu N: ";
    if (!(cin >> N)) return 0;

    auto start = high_resolution_clock::now();
    long long f1 = 0, f2 = 1, last = 0;
    for (int i = 0; i < N; ++i) {
        last = f1;                 // phần tử i
        long long next = f1 + f2;
        f1 = f2;
        f2 = next;
    }
    auto end = high_resolution_clock::now();

    duration<double> secs = end - start;

    cout << "Gia tri cuoi (vong lap): " << last << "\n";
    cout << "Thoi gian (vong lap): "
         << scientific << setprecision(9) << secs.count() << " s\n";

    return 0;
}
