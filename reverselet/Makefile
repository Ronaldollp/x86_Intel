# Bloque de variables: define el compilador y las banderas para x86 de 32 bits con depuración y avisos.
CC=gcc # Usa gcc como controlador de compilación y enlazado.
CFLAGS=-m32 -g -Wall # Genera código de 32 bits (-m32), incluye símbolos de depuración (-g) y activa advertencias (-Wall).

# Bloque objetivo principal: enlaza los objetos para generar el ejecutable 'reverselet'.
all: main.o reverselet.o # Indica que 'all' depende de main.o y reverselet.o.
	$(CC) $(CFLAGS) -z noexecstack main.o reverselet.o -o reverselet # Enlaza ambos objetos en 'reverselet' con pila no ejecutable.

# Bloque de compilación de C: compila main.c a código objeto de 32 bits.
main.o: main.c reverselet.h # Recompila main.o si cambian main.c o reverselet.h.
	$(CC) $(CFLAGS) -c main.c -o main.o # Compila main.c hasta main.o sin enlazar.

# Bloque de ensamblado NASM: ensambla reverselet.s a objeto ELF de 32 bits.
reverselet.o: reverselet.s # Reensambla reverselet.o si cambia reverselet.s.
	nasm -f elf32 -g reverselet.s -o reverselet.o # Genera reverselet.o en formato elf32 con información de depuración.

# Bloque de limpieza: elimina objetos y el ejecutable generado.
clean: # Objetivo invocado con 'make clean'.
	rm -rf *.o reverselet # Borra ficheros objeto y el binario 'reverselet'.