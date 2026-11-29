# STM32H753 Hello World (Renode + VS Code)

Минимальный проект "Hello World" для микроконтроллера **STM32H753** (Cortex-M7), 
который выводит строку через USART3 и эмулируется в **Renode**.

## 📋 Требования

Перед началом работы убедитесь, что установлены следующие инструменты:

*   **GCC для ARM:** `sudo apt install gcc-arm-none-eabi binutils-arm-none-eabi libnewlib-arm-none-eabi`
*   **Система сборки:** `sudo apt install cmake ninja-build`
*   **Renode:** Скачайте `.deb` пакет с [GitHub Releases](https://github.com/renode/renode/releases) и установите через `sudo apt install ./renode_*.deb`
*   **VS Code:** С расширениями `ms-vscode.cpptools`, `ms-vscode.cmake-tools`, `marus25.cortex-debug`.

## 🛠 Структура проекта

```text
.
├── CMakeLists.txt              # Основной файл сборки
├── linker.ld                   # Скрипт линковки (память, секции)
├── startup_stm32h753.s         # Стартовый ассемблерный код (вектора, Reset)
├── src/
│   └── main.c                  # Исходный код (USART3 + Hello World)
├── renode/
│   ├── hello.resc              # Скрипт запуска эмулятора Renode
│   └── stm32h753.repl          # Описание периферии (USART3)
├── toolchain-arm-none-eabi.cmake # Настройки кросс-компиляции
└── .vscode/                    # Настройки VS Code (IntelliSense, отладка)