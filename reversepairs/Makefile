# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'reversepairs'.
all: main.o reversepairs.o # Indica que 'all' depende de main.o y reversepairs.o.
	$(CC) $(CFLAGS) -z noexecstack main.o reversepairs.o -o reversepairs # Enlaza ambos objetos en 'reversepairs' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c reversepairs.h # Recompila main.o si cambian main.c o reversepairs.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla reversepairs.s a objeto ELF de 32 bits.
reversepairs.o: reversepairs.s # Reensambla reversepairs.o si cambia reversepairs.s.
	nasm -f elf32 -g reversepairs.s -o reversepairs.o # Genera reversepairs.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o reversepairs # Borra ficheros objeto y el binario 'reversepairs'.