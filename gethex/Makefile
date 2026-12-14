# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'gethex'.
all: main.o gethex.o # Indica que 'all' depende de main.o y gethex.o.
	$(CC) $(CFLAGS) -z noexecstack main.o gethex.o -o gethex # Enlaza ambos objetos en 'gethex' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c gethex.h # Recompila main.o si cambian main.c o gethex.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla gethex.s a objeto ELF de 32 bits.
gethex.o: gethex.s # Reensambla gethex.o si cambia gethex.s.
	nasm -f elf32 -g gethex.s -o gethex.o # Genera gethex.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o gethex # Borra ficheros objeto y el binario 'gethex'.