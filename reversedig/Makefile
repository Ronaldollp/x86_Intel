# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'reversedig'.
all: main.o reversedig.o # Indica que 'all' depende de main.o y reversedig.o.
	$(CC) $(CFLAGS) -z noexecstack main.o reversedig.o -o reversedig # Enlaza ambos objetos en 'reversedig' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c reversedig.h # Recompila main.o si cambian main.c o reversedig.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla reversedig.s a objeto ELF de 32 bits.
reversedig.o: reversedig.s # Reensambla reversedig.o si cambia reversedig.s.
	nasm -f elf32 -g reversedig.s -o reversedig.o # Genera reversedig.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o reversedig # Borra ficheros objeto y el binario 'reversedig'.