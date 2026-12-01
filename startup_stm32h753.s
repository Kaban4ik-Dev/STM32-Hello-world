.syntax unified // Включение унифицированного синтаксиса ARM
.cpu cortex-m7  // Указание цели компоновщику
.fpu fpv5-d16   // Включение floating-point unit с одинарной/двойной точностью 
.thumb

.global g_pfnVectors    // Экспорт таблицы векторов 
.global Reset_Handler   // Экспорт функции сброса 

.section .isr_vector,"a",%progbits  // Создание секции с именем .isr_vector
g_pfnVectors:                       // Метка начала таблицы векторов 
    .word _estack                   // Начальный указатель на стек (читаются первые 32 бита при запуске) 
    .word Reset_Handler             // Функция сброса (выполняется сразу после начального указателя) 
    .word Default_Handler           // NMI 
    .word Default_Handler           // HardFault 
    .word Default_Handler           // MemManage 
    .word Default_Handler           // BusFault 
    .word Default_Handler           // UsageFault 
    .rept 64
    .word Default_Handler           // Заполнение оставшихся прерываний значением по умолчанию 
    .endr

.section .text.Reset_Handler    // Определение функции сброса 
.weak Reset_Handler             // Слабый указатель позволяет переопределять функцию в другом файле 
.type Reset_Handler, %function  // Определение символа как функции 
Reset_Handler:
    // Шаг 1: копирование .data из FLASH в RAM
    ldr r0, =_sidata        // r0 = источник (LMA .data, во FLASH)
    ldr r1, =_sdata         // r1 = приёмник (VMA .data, в RAM)
    ldr r2, =_edata         // r2 = конец приёмника
1:  cmp r1, r2
    bge 2f                  // если r1 >= r2 — копирование закончено
    ldr r3, [r0], #4        // r3 = *r0// r0 += 4
    str r3, [r1], #4        // *r1 = r3// r1 += 4
    b 1b                    // назад к метке 1
    // Шаг 2: зануление .bss
2:  ldr r1, =_sbss
    ldr r2, =_ebss
    mov r3, #0
3:  cmp r1, r2
    bge 4f
    str r3, [r1], #4
    b 3b
    // Шаг 3: вызов main (не обрабатывает возврат)
4:  bl main
    // Если main вернулся, то начинается бесконечный цикл
5:  b 5b
.size Reset_Handler, .-Reset_Handler    // Указание размера функции

// Обработчик по умлочанию - бесконечный цикл
.section .text.Default_Handler,"ax",%progbits
Default_Handler:
    b Default_Handler
