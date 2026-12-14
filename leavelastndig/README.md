# leavelastndig — Conservar los últimos n dígitos (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto y un entero `n` (`n >= 0`), elimina todos los caracteres que no sean dígitos decimales (`'0'`–`'9'`) y deja únicamente los últimos `n` dígitos en su orden original.

## Estructura del proyecto

* `leavelastndig.h`: cabecera con la declaración de `char *leavelastndig(char *s, int n)`.
* `leavelastndig.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida argumentos, lee `n` con `sscanf`, invoca a `leavelastndig` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que haya al menos dos argumentos (`cadena` y `n`) y lee `n` con `sscanf` exigiendo `n >= 0`. Si no es válido, muestra un mensaje y retorna `-1`.
2. **Filtrado en ensamblador (`leavelastndig.s`)**:
   * Si `n <= 0`, escribe `'\0'` al inicio de `s` y devuelve `s`.
   * En caso contrario, cuenta cuántos dígitos decimales (`'0'`–`'9'`) contiene `s`.
   * Calcula cuántos dígitos iniciales deben descartarse (`total - n`, si `total > n`) y recorre `s` una segunda vez compactando *in-place* únicamente los últimos `n` dígitos, cerrando con `'\0'` y devolviendo `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

El algoritmo realiza **dos pasadas rápidas sobre el mismo búfer** (*in-place*) usando registros:

1. **Primera pasada (`count_start`)**: `esi` recorre `s` hasta `'\0'` y `ebx` cuenta cuántos bytes cumplen `'0' <= al <= '9'`.
2. **Ajuste (`prepare_copy`)**: si `ebx > n`, se asigna `ebx = ebx - n` para saber cuántos dígitos iniciales omitir; si `ebx <= n`, se pone `ebx = 0` para conservar todos los dígitos encontrados.
3. **Segunda pasada (`copy_start` / `keep_digit`)**: `esi` vuelve a leer `s` y `edi` escribe *in-place* solo los dígitos una vez agotados los `ebx` iniciales a descartar. Al llegar a `'\0'`, se escribe `0` en `[edi]`.

* **Complejidad temporal**: $O(m)$, donde $m$ es la longitud de `s` (dos recorridos lineales).
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./leavelastndig "a1b2c3d4e5" 3
./leavelastndig "precio: 1234 y codigo 56" 4
./leavelastndig "sin-digitos" 2
./leavelastndig "12345" 0