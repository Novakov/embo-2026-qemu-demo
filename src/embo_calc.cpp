#include <cstdio>
#include <cstdint>

struct EmboCalc {
    volatile std::uint32_t id;
    volatile std::uint32_t a;
    volatile std::uint32_t b;
    volatile std::uint32_t operation;
    volatile std::uint32_t result;
};

int main() {
    printf("Hello, World!\n");

    auto p = reinterpret_cast<EmboCalc*>(0xF0000000);

    printf("emBO ID: 0x%08lX\n", p->id);

    p->a = 50;
    p->b = 40;
    p->operation = 1;
    printf("emBO Result: %lu\n", p->result);

    p->operation = 2;
    printf("emBO Result: %lu\n", p->result);

    return 0;
}