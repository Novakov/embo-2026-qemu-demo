.syntax  unified
.arch    armv7-m
.thumb

.section .vectors
.align   2
.globl   __Vectors
__Vectors:
    .long    __StackTop                         /*     Top of Stack */
    .long    Reset_Handler                      /*     Reset Handler */
    .long    Fault_Handler                        /* -14 NMI Handler */
    .long    Fault_Handler                  /* -13 Hard Fault Handler */
    .long    Fault_Handler                  /* -12 MPU Fault Handler */
    .long    Fault_Handler                   /* -11 Bus Fault Handler */
    .long    Fault_Handler                 /* -10 Usage Fault Handler */
    .long    0                                  /*     Reserved */
    .long    0                                  /*     Reserved */
    .long    0                                  /*     Reserved */
    .long    0                                  /*     Reserved */
    .long    SVC_Handler                        /*  -5 SVCall Handler */
    .long    DebugMon_Handler                   /*  -4 Debug Monitor Handler */
    .long    0                                  /*     Reserved */
    .long    PendSV_Handler                     /*  -2 PendSV Handler */
    .long    SysTick_Handler                    /*  -1 SysTick Handler */
    .long    Interrupt0_Handler

.section .text
.align 2

.globl Reset_Handler
.thumb_func
Reset_Handler:
    ldr      r1, =__data_load_start
    ldr      r2, =__data_start__
    ldr      r3, =__data_end__

    .copy_data:
        cmp      r2, r3
        ittt     lt
        ldrlt    r0, [r1], #4
        strlt    r0, [r2], #4
    blt      .copy_data

    ldr      r1, =__bss_start__
    ldr      r2, =__bss_end__

    movs     r0, 0
    .clear_bss:
        cmp      r1, r2
        itt      lt
        strlt    r0, [r1], #4
    blt      .clear_bss

    bl initialise_monitor_handles
    bl main

    ldr r0, =0
    b exit

.globl Fault_Handler
.thumb_func
Fault_Handler:
    b .

.globl SVC_Handler
.thumb_func
SVC_Handler:
    b .

.globl DebugMon_Handler
.thumb_func
DebugMon_Handler:
    b .

.globl PendSV_Handler
.thumb_func
PendSV_Handler:
    b .

.globl SysTick_Handler
.thumb_func
SysTick_Handler:
    b .


.globl Interrupt0_Handler
.thumb_func
.weak Interrupt0_Handler
Interrupt0_Handler:
    b .
