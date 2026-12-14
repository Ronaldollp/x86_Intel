# leavelongestnum — Conservar la secuencia más larga de dígitos (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, localiza la secuencia contigua más larga de dígitos decimales (`'0'`–`'9'`), elimina todo lo demás compactando la cadena *in-place* y muestra el resultado por consola.

## Estructura del proyecto

* `leavelongestnum.h`: cabecera con la declaración de `char *leavelongestnum(char *s, int n)`.
* `leavelongestnum.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida argumentos, invoca a `leavelongestnum` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos la cadena en `argv[1]` (y, si se pasa `argv[2]`, lo valida como entero con `sscanf`). Si falta `argv[1]` o `argv[2]` no es válido, retorna `-1`.
2. **Búsqueda y compactación en ensamblador (`leavelongestnum.s`)**: recorre `s` hasta `'\0'` registrando el inicio y la longitud de cada racha contigua de dígitos `'0'`–`'9'`. Actualiza `best_start` y `best_len` cada vez que una secuencia supera estrictamente a `best_len`. Al terminar, copia la secuencia ganadora al inicio de `s`, escribe `'\0'` y devuelve `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

El algoritmo realiza una **pasada de detección** seguida de una **copia *in-place*** de la secuencia ganadora:

* **Detección de rachas (`scan_loop` / `not_digit` / `check_end_seq`)**: al entrar en un dígito (`'0'..'9'`) con longitud actual `0`, guarda su dirección de inicio y empieza a contar; al salir de la racha (o al llegar a `'\0'`), si `curr_len > best_len`, actualiza `best_len` y `best_start`.
* **Compactación (`copy_best` / `copy_loop`)**: escribe `best_len` bytes desde `best_start` a partir del inicio de `s` (`edi`) y coloca el byte nulo `0` al final.

* **Complejidad temporal**: $O(m)$, donde $m$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$ (variables locales fijas en el marco de pila y registros).

## Compilación y ejecución

```bash
make clean && make
./leavelongestnum "ab12c3456de789f" 0
./leavelongestnum "sin-numeros-aqui" 0
./leavelongestnum "12ab34cd56" 0