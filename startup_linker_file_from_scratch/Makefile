#CrossCompiler
CC=arm-none-eabi-gcc
#Processor
MACHINE=cortex-m4
#Compiler Flags
CFLAGS= -c -mcpu=$(MACHINE) -mthumb -mfloat-abi=soft -Wall -std=gnu11 -O0
#Linker Flags
LFLAGS= -mcpu=$(MACHINE) -mthumb -mfloat-abi=soft --specs=nano.specs -T stm32_ls.ld -Wl,-Map=final.map

#Creating output of main.c to main.o
#Target: Dependencies
all:main.o led.o stm32_startup.o syscalls.o final.elf

main.o:main.c
    #$^ denotes dependency, $@ denotes target
	$(CC) $(CFLAGS) -o $@ $^   

led.o:led.c
    #$^ denotes dependency, $@ denotes target
	$(CC) $(CFLAGS) -o $@ $^   

stm32_startup.o:stm32_startup.c
    #$^ denotes dependency, $@ denotes target
	$(CC) $(CFLAGS) -o $@ $^  

syscalls.o:syscalls.c
    #$^ denotes dependency, $@ denotes target
	$(CC) $(CFLAGS) -o $@ $^ 	

final.elf:main.o led.o stm32_startup.o syscalls.o
	#$^ denotes dependency, $@ denotes target
	$(CC) $(LFLAGS) -o $@ $^   


clean:
	rm -rf *.o