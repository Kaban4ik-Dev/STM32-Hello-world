# Hello World на STM32H753

Минимальный проект "Hello World" для микроконтроллера STM32H753 (Cortex-M7), который выводит строку через USART3 и эмулируется в Renode.

## Инструкция к установке

### 1. Установите необходимые компоненты:

* Компилятор, система сборки и библиотеки:
```bash
sudo apt update
sudo apt install -y build-essential cmake ninja-build git \
    gcc-arm-none-eabi binutils-arm-none-eabi \
    gdb-multiarch libnewlib-arm-none-eabi
```
* Renode: 
```bash
cd ~/Downloads
wget https://github.com/renode/renode/releases/download/v1.17.1/renode-1.17.1.linux-portable.tar.gz
tar xzf renode-1.17.1.linux-portable.tar.gz
mv renode_1.17.1_linux_portable ~/renode
```
* VS Code c расширениями: `ms-vscode.cpptools`, `ms-vscode.cmake-tools`, `marus25.cortex-debug`.
* Для удобства рекомендуется дополнительно установить расширения: `dan-c-underwood.arm`, `ms-vscode.cpptools-extension-pack`, `ms-vscode.cpptools-themes`.

## Структура проекта

```text
.
├── CMakeLists.txt                  # Основной файл сборки
├── linker.ld                       # Скрипт линковки
├── startup_stm32h753.s             # Стартовый ассемблерный код
├── src/
│   └── main.c                      # Исходный код
├── renode/
│   ├── hello.resc                  # Скрипт запуска эмулятора Renode
│   └── stm32h753.repl              # Описание периферии (USART3)
├── toolchain-arm-none-eabi.cmake   # Настройки кросс-компиляции
└── .vscode/                        # Настройки VS Code
```

## Скрипты
В корневой папке проекта лежат скрипты:
1. `check_install.sh` выводит в консоль информацию об установленных средствах эмуляции Renode. Если Renode установлен правильно, то вывод должен быть примерно таким:
```txt
Renode v1.17.1
  build: 1.17.1+20261123gite91f8232b
  build type: Release
  runtime: .NET 10.0.15
                              Instead of opening a window, listen for Monitor commands on the specified port. Specify 0 to automatically assign an unused port. Specify -1 to disable both the port and the GUI monitor.
  --disable-gui               BOOLEAN
                              Disable GUI support. It automatically sets HideMonitor.
                              Alias to --disable-gui.
                              Do not show log messages in a console.
                              Initialize GUI for Robot tests debugging
  --console                   BOOLEAN
                              Run the Monitor in the console instead of a separate window
/home/<user>/renode/platforms/cpus/stm32<model>.repl
...
```
Важно, чтобы среди моделей была требуемая `stm32h753.repl`.

2. `build.sh` отвечает за сборку проекта.
3. `check_elf.sh` проверяет содержимое собранного файла. Если файл собран верно, то вывод должен быть примерно таким:
```text
build/stm32h753_hello: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), statically linked, with debug_info, not stripped
   text    data     bss     dec     hex filename
    532       0       0     532     214 build/stm32h753_hello
  Machine:                           ARM
  Entry point address:               0x80001b1
  Flags:                             0x5000400, Version5 EABI, hard-float ABI
  ```
  4. `run.sh` отвечает за запуск программы. В результате исполнения этого файла, в консоли должен появиться вывод `Hello from STM32H753!`. Сразу после появления вывода в консоли, введите `quit` для завершения работы.

  ## Дополнительно
  Если используете IntelliSence, то рекомендуется использовать для подсветки компилятор `arm-none-eabi-gcc`.