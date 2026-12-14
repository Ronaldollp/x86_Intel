# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los ficheros objeto en el ejecutable 'leaverng'.
all: main.o leaverng.o # Indica que 'all' depende de main.o y leaverng.o.
	$(CC) $(CFLAGS) -z noexecstack main.o leaverng.o -o leaverng # Enlaza ambos objetos en 'leaverng' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c leaverng.h # Recompila main.o si cambian main.c o leaverng.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla leaverng.s a objeto ELF de 32 bits.
leaverng.o: leaverng.s # Reensambla leaverng.o si cambia leaverng.s.
	nasm -f elf32 -g leaverng.s -o leaverng.o # Genera leaverng.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o leaverng # Borra ficheros objeto y el binario 'leaverng'.