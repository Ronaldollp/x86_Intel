# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'remrep'.
all: main.o remrep.o # Indica que 'all' depende de main.o y remrep.o.
	$(CC) $(CFLAGS) -z noexecstack main.o remrep.o -o remrep # Enlaza ambos objetos en 'remrep' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c remrep.h # Recompila main.o si cambian main.c o remrep.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla remrep.s a objeto ELF de 32 bits.
remrep.o: remrep.s # Reensambla remrep.o si cambia remrep.s.
	nasm -f elf32 -g remrep.s -o remrep.o # Genera remrep.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o remrep # Borra ficheros objeto y el binario 'remrep'.