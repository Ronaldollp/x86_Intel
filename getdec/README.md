# getdec — Escanear el primer número decimal sin signo (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, localiza la primera secuencia contigua de dígitos decimales (`'0'`–`'9'`), convierte su valor a `unsigned int` y muestra el resultado por consola.

## Estructura del proyecto

* `getdec.h`: cabecera con la declaración de `unsigned int getdec(char *s)`.
* `getdec.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento, invoca a `getdec` e imprime el resultado con `%u`.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos un argumento (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Escaneo en ensamblador (`getdec.s`)**: recorre `s` hasta hallar el primer carácter en `'0'..'9'`. A partir de ahí, convierte cada dígito restando `'0'`, acumula el valor multiplicando el acumulado anterior por 10 mediante desplazamientos y sumas (`eax * 8 + eax * 2`), se detiene al llegar a un no-dígito o a `'\0'` y devuelve el resultado en `eax`. Si no hay dígitos, devuelve `0`.
3. **Salida en C (`main.c`)**: imprime el número decimal sin signo (`%u`) y retorna `0`.

## Funcionamiento algorítmico

El algoritmo consta de **búsqueda inicial** y **acumulación posicional en base 10**:

* **Búsqueda (`find_digit`)**: ignora cualquier byte distinto de `'0'..'9'` hasta encontrar el primer dígito o el terminador nulo `0`.
* **Conversión y acumulación (`parse_digits`)**: para cada dígito `d` (`0..9`), actualiza `acc = acc * 10 + d` hasta leer un carácter fuera de `'0'..'9'` o `0`. La multiplicación por `10` se realiza con `shl eax, 3` (`8 * acc`) y `shl ebx, 1` (`2 * acc`) sumados en `eax`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud recorrida hasta el final del primer número (o del final de la cadena).
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./getdec "abc42def99"
./getdec "valor: 2026 euros"
./getdec "sin-numeros"