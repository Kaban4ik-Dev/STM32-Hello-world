#include <stdint.h>

#define PERIPH_BASE      0x40000000UL
#define USART3_BASE      (PERIPH_BASE + 0x00004800UL)

typedef struct {
    volatile uint32_t CR1, CR2, CR3, BRR, GTPR, RTOR, RQR, ISR,
                      ICR, RDR, TDR, PRESC;
} USART_TypeDef;

#define USART3  ((USART_TypeDef *)USART3_BASE)

#define USART_CR1_UE   (1U << 0)
#define USART_CR1_TE   (1U << 3)
#define USART_ISR_TXE  (1U << 7)

static void uart_init(void)
{
    /* 64 MHz kernel clock для USART3 в Renode-модели;
       115200 бод => BRR ≈ 64e6 / 115200 ≈ 556 */
    USART3->BRR = 556;
    USART3->CR1 = USART_CR1_UE | USART_CR1_TE;
}

static void uart_putc(char c)
{
    while (!(USART3->ISR & USART_ISR_TXE)) { }
    USART3->TDR = (uint8_t)c;
}

static void uart_puts(const char *s)
{
    while (*s) uart_putc(*s++);
}

int main(void)
{
    uart_init();
    uart_puts("Hello from STM32H753!\r\n");
    for (;;) { }
    return 0;
}