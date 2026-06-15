.syntax unified
.cpu cortex-m4
.thumb

// Глобальна таблиця векторів
.global vtable

// Таблиця векторів виключень
vtable:
    .word __stack_start
    .word __hard_reset__+1

// Точка старту програми
__hard_reset__:
    // Завантаження адреси стеку в r0
    ldr r0, =__stack_start
    // Встановлення stack pointer
    mov sp, r0
    // Нескінченний цикл
    b __hard_reset__