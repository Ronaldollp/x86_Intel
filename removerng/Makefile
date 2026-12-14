// Bloque de variables de compilación: define el compilador C y las banderas comunes para generar código x86 de 32 bits con depuración y avisos.
CC=gcc // Selecciona gcc como controlador del compilador C y enlazador.
CFLAGS=-m32 -g -Wall // Compila en 32 bits (-m32), incluye información de depuración para gdb (-g) y activa advertencias (-Wall).

// Bloque de regla por defecto: construye el ejecutable final 'removerng' a partir de los ficheros objeto compilados.
all: main.o removerng.o // Declara que el objetivo 'all' depende de que main.o y removerng.o existan y estén actualizados.
	$(CC) $(CFLAGS) -z noexecstack main.o removerng.o -o removerng // Enlaza main.o y removerng.o en un binario de 32 bits llamado 'removerng' marcando la pila como no ejecutable.

// Bloque de compilación de C: traduce main.c a código objeto de 32 bits cuando cambia main.c o removerng.h.
main.o: main.c removerng.h // Indica que main.o depende de main.c y de la cabecera removerng.h.
	$(CC) $(CFLAGS) -c main.c -o main.o // Compila main.c solo hasta objeto (-c) generando main.o sin ejecutar el enlazado final.

// Bloque de ensamblado de NASM: traduce removerng.s a formato objeto ELF de 32 bits con símbolos de depuración.
removerng.o: removerng.s // Indica que removerng.o debe regenerarse si se modifica removerng.s.
	nasm -f elf32 -g removerng.s -o removerng.o // Ensambla removerng.s con NASM en formato ELF de 32 bits (-f elf32) e información de depuración (-g) hacia removerng.o.

// Bloque de limpieza: elimina los ficheros objeto y el ejecutable generados para dejar el directorio limpio.
clean: // Define el objetivo 'clean' (se invoca explícitamente con 'make clean').
	rm -rf *.o removerng // Borra todos los ficheros objeto (*.o) y el binario 'removerng' sin pedir confirmación.