#include <iostream>
#include <vector>

int main() {
    std::vector<int> v{1, 2, 3};
    int sum = 0;
    for (int x : v) sum += x;
    std::cout << "Hello from g++ " << __VERSION__ << ", sum = " << sum << '\n';
    return 0;
}
