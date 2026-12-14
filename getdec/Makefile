# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'getdec'.
all: main.o getdec.o # Indica que 'all' depende de main.o y getdec.o.
	$(CC) $(CFLAGS) -z noexecstack main.o getdec.o -o getdec # Enlaza ambos objetos en 'getdec' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c getdec.h # Recompila main.o si cambian main.c o getdec.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla getdec.s a objeto ELF de 32 bits.
getdec.o: getdec.s # Reensambla getdec.o si cambia getdec.s.
	nasm -f elf32 -g getdec.s -o getdec.o # Genera getdec.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o getdec # Borra ficheros objeto y el binario 'getdec'.