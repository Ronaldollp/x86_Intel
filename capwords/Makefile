# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'capwords'.
all: main.o capwords.o # Indica que 'all' depende de main.o y capwords.o.
	$(CC) $(CFLAGS) -z noexecstack main.o capwords.o -o capwords # Enlaza ambos objetos en 'capwords' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c capwords.h # Recompila main.o si cambian main.c o capwords.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla capwords.s a objeto ELF de 32 bits.
capwords.o: capwords.s # Reensambla capwords.o si cambia capwords.s.
	nasm -f elf32 -g capwords.s -o capwords.o # Genera capwords.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o capwords # Borra ficheros objeto y el binario 'capwords'.