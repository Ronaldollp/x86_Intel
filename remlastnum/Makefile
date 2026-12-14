# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'remlastnum'.
all: main.o remlastnum.o # Indica que 'all' depende de main.o y remlastnum.o.
	$(CC) $(CFLAGS) -z noexecstack main.o remlastnum.o -o remlastnum # Enlaza ambos objetos en 'remlastnum' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c remlastnum.h # Recompila main.o si cambian main.c o remlastnum.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla remlastnum.s a objeto ELF de 32 bits.
remlastnum.o: remlastnum.s # Reensambla remlastnum.o si cambia remlastnum.s.
	nasm -f elf32 -g remlastnum.s -o remlastnum.o # Genera remlastnum.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o remlastnum # Borra ficheros objeto y el binario 'remlastnum'.