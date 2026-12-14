# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'leavelastndig'.
all: main.o leavelastndig.o # Indica que 'all' depende de main.o y leavelastndig.o.
	$(CC) $(CFLAGS) -z noexecstack main.o leavelastndig.o -o leavelastndig # Enlaza ambos objetos en 'leavelastndig' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c leavelastndig.h # Recompila main.o si cambian main.c o leavelastndig.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla leavelastndig.s a objeto ELF de 32 bits.
leavelastndig.o: leavelastndig.s # Reensambla leavelastndig.o si cambia leavelastndig.s.
	nasm -f elf32 -g leavelastndig.s -o leavelastndig.o # Genera leavelastndig.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o leavelastndig # Borra ficheros objeto y el binario 'leavelastndig'.