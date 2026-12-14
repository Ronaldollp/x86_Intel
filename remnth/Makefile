// Bloque de variables: define compilador y banderas para x86 de 32 bits con depuración y avisos.
CC=gcc // Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall // Compila en 32 bits (-m32), incluye símbolos de depuración (-g) y habilita advertencias (-Wall).

// Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'remnth'.
all: main.o remnth.o // Indica que 'all' requiere main.o y remnth.o.
	$(CC) $(CFLAGS) -z noexecstack main.o remnth.o -o remnth // Enlaza ambos objetos en el binario 'remnth' con pila no ejecutable.

// Bloque objeto C: compila main.c a código objeto de 32 bits.
main.o: main.c remnth.h // Recompila main.o si cambian main.c o remnth.h.
	$(CC) $(CFLAGS) -c main.c -o main.o // Genera main.o sin enlazar.

// Bloque objeto NASM: ensambla remnth.s a formato objeto ELF de 32 bits.
remnth.o: remnth.s // Reensambla remnth.o si cambia remnth.s.
	nasm -f elf32 -g remnth.s -o remnth.o // Produce remnth.o en formato elf32 con información de depuración.

// Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: // Objetivo invocado con 'make clean'.
	rm -rf *.o remnth // Borra ficheros objeto y el ejecutable 'remnth'.