# gethex — Escanear el primer número hexadecimal (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, localiza la primera secuencia contigua de dígitos hexadecimales (`'0'`–`'9'`, `'a'`–`'f'`, `'A'`–`'F'`), convierte su valor a `unsigned int` y muestra el resultado por consola.

## Estructura del proyecto

* `gethex.h`: cabecera con la declaración de `unsigned int gethex(char *s)`.
* `gethex.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento, invoca a `gethex` e imprime el resultado.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos un argumento (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Escaneo en ensamblador (`gethex.s`)**: recorre `s` hasta encontrar el primer dígito hexadecimal válido (`0..9`, `a..f`, `A..F`). A partir de ahí, acumula el valor multiplicando el total anterior por 16 (`shl eax, 4`) y sumando el dígito actual (`0..15`), deteniéndose al leer un carácter no hexadecimal o `'\0'`. Si no encuentra ningún dígito hexadecimal, devuelve `0` en `eax`.
3. **Salida en C (`main.c`)**: imprime el valor obtenido en decimal sin signo y en hexadecimal, retornando `0`.

## Funcionamiento algorítmico

El algoritmo combina **búsqueda del primer dígito hexadecimal**, **conversión de carácter a `0..15`** y **acumulación en base 16**:

* **Conversión (`hex_digit_val`)**: mapea `'0'..'9'` a `0..9`, `'a'..'f'` a `10..15` y `'A'..'F'` a `10..15`; devuelve `-1` (`0xFF`) para cualquier otro carácter.
* **Acumulación (`parse_hex`)**: al leer cada dígito válido `v` (`0..15`), hace `eax = (eax << 4) + v` hasta encontrar un byte fuera de base 16 o el terminador nulo `0`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud recorrida hasta el final del primer número hexadecimal (o del final de la cadena).
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./gethex "addr=1a2B;next=FF"
./gethex "val: 0x10"
./gethex "sin-hex"