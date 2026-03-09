#include <cstdio>
#include <cstdint>
#include <atomic>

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

std::atomic<bool> operation_completed{false};

extern "C" void Interrupt0_Handler() {
    printf("interrupt received!\n");
    operation_completed.store(true);
}

int main() {
    printf("Hello, World!\n");

    // Enable interrupts
    *reinterpret_cast<volatile std::uint32_t*>(0xE000E100) = 1;

    auto p = reinterpret_cast<EmboCalc*>(0xF0000000);

    printf("emBO ID: 0x%08lX\n", p->id);

    Operation op = {
        .a = 50,
        .b = 40,
        .operation = 1,
        .result = 0
    };

    p->operation = reinterpret_cast<std::uint32_t>(&op);
    
    while(!operation_completed.load());

    printf("emBO Result: %lu\n", op.result);

    return 0;
}