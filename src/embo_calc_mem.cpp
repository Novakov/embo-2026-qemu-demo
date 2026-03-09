#include <cstdio>
#include <cstdint>

struct EmboCalc {
    volatile std::uint32_t id;
    volatile std::uint32_t operation;
};

struct Operation {
    std::uint32_t a;
    std::uint32_t b;
    std::uint32_t operation;
    std::uint32_t result;
};

int main() {
    printf("Hello, World!\n");

    auto p = reinterpret_cast<EmboCalc*>(0xF0000000);

    printf("emBO ID: 0x%08lX\n", p->id);

    Operation op = {
        .a = 50,
        .b = 40,
        .operation = 1,
        .result = 0
    };

    p->operation = reinterpret_cast<std::uint32_t>(&op);
    printf("emBO Result: %lu\n", op.result);
    
    op.operation = 2;
    p->operation = reinterpret_cast<std::uint32_t>(&op);
    printf("emBO Result: %lu\n", op.result);

    return 0;
}