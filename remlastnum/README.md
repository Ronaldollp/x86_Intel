# remlastnum — Eliminar la última secuencia de dígitos (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, localiza la última secuencia contigua de dígitos decimales (`'0'`–`'9'`), elimina únicamente esa secuencia compactando la cadena *in-place* y muestra el resultado por consola.

## Estructura del proyecto

* `remlastnum.h`: cabecera con la declaración de `char *remlastnum(char *s)`.
* `remlastnum.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento de entrada, llama a `remlastnum` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya proporcionado una cadena (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Localización y eliminación en ensamblador (`remlastnum.s`)**: recorre `s` hasta `'\0'` registrando el inicio (`ebx`) y el fin exclusivo (`edx`) de cada secuencia de dígitos `'0'`–`'9'`. Al terminar el recorrido, si `ebx != 0`, copia el resto de la cadena desde `edx` sobre `ebx` (incluyendo el `'\0'` final) y devuelve el puntero original `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

El algoritmo realiza una **pasada de localización** seguida de un **desplazamiento *in-place* de la cola**:

* **Detección (`scan_loop` / `digit_run` / `end_run`)**: cada vez que comienza una secuencia de dígitos, `ebx` apunta a su primer dígito; al terminar la secuencia, `edx` apunta al primer byte posterior a ella. Así, al final de `s`, `(ebx, edx)` delimita exactamente la última racha numérica.
* **Compactación (`remove_last_seq` / `copy_tail`)**: si no hubo dígitos (`ebx == 0`), no modifica nada. Si hubo, `edi` comienza en `ebx` y `esi` en `edx`, copiando los caracteres posteriores (y el terminador `'\0'`) hacia la izquierda.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./remlastnum "a12b345c6789d"
./remlastnum "item10-fin2026"
./remlastnum "sin-digitos"