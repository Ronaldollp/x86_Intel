# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'replnum'.
all: main.o replnum.o # Indica que 'all' depende de main.o y replnum.o.
	$(CC) $(CFLAGS) -z noexecstack main.o replnum.o -o replnum # Enlaza ambos objetos en 'replnum' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c replnum.h # Recompila main.o si cambian main.c o replnum.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla replnum.s a objeto ELF de 32 bits.
replnum.o: replnum.s # Reensambla replnum.o si cambia replnum.s.
	nasm -f elf32 -g replnum.s -o replnum.o # Genera replnum.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o replnum # Borra ficheros objeto y el binario 'replnum'.