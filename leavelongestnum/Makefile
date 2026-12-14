# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'leavelongestnum'.
all: main.o leavelongestnum.o # Indica que 'all' depende de main.o y leavelongestnum.o.
	$(CC) $(CFLAGS) -z noexecstack main.o leavelongestnum.o -o leavelongestnum # Enlaza ambos objetos en 'leavelongestnum' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c leavelongestnum.h # Recompila main.o si cambian main.c o leavelongestnum.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla leavelongestnum.s a objeto ELF de 32 bits.
leavelongestnum.o: leavelongestnum.s # Reensambla leavelongestnum.o si cambia leavelongestnum.s.
	nasm -f elf32 -g leavelongestnum.s -o leavelongestnum.o # Genera leavelongestnum.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o leavelongestnum # Borra ficheros objeto y el binario 'leavelongestnum'.