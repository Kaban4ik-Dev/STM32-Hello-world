ENTRY(Reset_Handler) /* Точка входа при перезапуске микроконтроллера */

MEMORY /* Описание физической памяти */
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 2048K
    RAM   (rwx) : ORIGIN = 0x24000000, LENGTH = 512K
}

_estack = ORIGIN(RAM) + LENGTH(RAM); /* Адрес вершины стека */

SECTIONS /* Секции памяти */
{
    .isr_vector : {             /* Таблица векторов */
        KEEP(*(.isr_vector))    /* Запрет компоновщику выбрасывать эту секции, даже если она пустая */
    } > FLASH

    .text : {
        *(.text*)   /* Исполняемый код */
        *(.rodata*) /* Данные только для чтения */
    } > FLASH

    .data : {
        *(.data*)       /* Инициализированные переменные */
    } > RAM AT > FLASH  /* Хранятся во FLASH, помещаются в RAM */
    _sidata = LOADADDR(.data);              /* Откуда копировать (адрес в FLASH) */
    _sdata  = ADDR(.data);                  /* Куда копировать (начало в RAM) */
    _edata  = ADDR(.data) + SIZEOF(.data);  /* Конец в RAM */

    .bss : {    /* Обнуление неинициализированных переменных */
        _sbss = .;
        *(.bss*)
        *(COMMON)
        _ebss = .;
    } > RAM
}