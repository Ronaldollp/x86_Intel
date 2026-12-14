CC=gcc                              # Define el compilador de C a utilizar (gcc)
CFLAGS=-m32 -Wall -g                # Banderas: -m32 (32 bits), -Wall (todas las advertencias), -g (depuración)

all: main.o removerng.o             # Regla principal: el ejecutable depende de ambos archivos objeto (.o)
	$(CC) $(CFLAGS) -z noexecstack main.o removerng.o -o removerng  # Enlaza los .o y crea el binario 'removerng'

main.o: main.c removerng.h          # Regla para compilar main.c si cambia él o su cabecera
	$(CC) $(CFLAGS) -c main.c -o main.o                           # Compila C a código objeto sin enlazar (-c)

removerng.o: removerng.s            # Regla para ensamblar removerng.s si se modifica
	nasm -f elf32 -g removerng.s -o removerng.o                   # Ensambla a formato ELF de 32 bits con debug

clean:                              # Regla auxiliar para limpiar archivos generados ('make clean')
	rm -f *.o removerng             # Borra todos los archivos objeto (.o) y el ejecutable final
