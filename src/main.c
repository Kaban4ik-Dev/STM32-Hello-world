#include <stdint.h>

#define PERIPH_BASE      0x40000000UL                   // Базовый адрес
#define USART3_BASE      (PERIPH_BASE + 0x00004800UL)   // Адрес обработчика USART3

typedef struct {
    volatile uint32_t CR1, CR2, CR3, BRR, GTPR, RTOR, RQR, ISR,
                      ICR, RDR, TDR, PRESC;
} USART_TypeDef;

#define USART3  ((USART_TypeDef *)USART3_BASE)  // Определение положения структуры USART3

#define USART_CR1_UE   (1U << 0)    // Флаг включения
#define USART_CR1_TE   (1U << 3)    // Флаг разрешения передачи
#define USART_ISR_TXE  (1U << 7)    // Флаг отсутствия данных в регистре передатчика

// Функция инициализации USART3
static void uart_init(void)
{
    USART3->BRR = 556;                          // Установка скорости в 115200
    USART3->CR1 = USART_CR1_UE | USART_CR1_TE;  // Включение USART3
}

// Функция отправки символа данных
static void uart_putc(char c)
{
    // Ожидание, пока место не освободится
    while (!(USART3->ISR & USART_ISR_TXE)) { }
    USART3->TDR = (uint8_t)c;
}

// Функция отправки строки данных
static void uart_puts(const char *s)
{
    while (*s) uart_putc(*s++);
}

// Основная функци программы
int main(void)
{
    uart_init();
    uart_puts("Hello from STM32H753!\r\n");
    // Ожидание прерываниий (бесконечный цикл без выполнения)
    for(;;) { __asm volatile("wfi"); }
    return 0;
}