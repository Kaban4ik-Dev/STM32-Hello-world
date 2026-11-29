file build/stm32h753_hello

arm-none-eabi-size build/stm32h753_hello

arm-none-eabi-nm build/stm32h753_hello | grep -E '_close_r|_write_r|_read_r|_lseek_r'

arm-none-eabi-readelf -h build/stm32h753_hello | grep -E 'Machine|Entry|Flags'