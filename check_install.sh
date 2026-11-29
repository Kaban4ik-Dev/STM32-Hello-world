renode --version
renode --help | grep -iE 'gui|headless|console'

find / -path '*platforms/cpus/*stm32*' 2>/dev/null