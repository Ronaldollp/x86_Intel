# reversedig — Invertir el orden de los dígitos (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, invierte únicamente el orden de los dígitos decimales (`'0'`–`'9'`) dejando el resto de caracteres en sus posiciones originales y muestra el resultado por consola.

## Estructura del proyecto

* `reversedig.h`: cabecera con la declaración de `char *reversedig(char *s)`.
* `reversedig.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento, invoca a `reversedig` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos un argumento (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Inversión de dígitos en ensamblador (`reversedig.s`)**: sitúa `esi` al inicio de `s` y `edi` en el último carácter de la cadena. Avanza `esi` y retrocede `edi` saltando caracteres que no estén en `'0'..'9'`; cuando ambos apuntan a dígitos y `esi < edi`, intercambia sus valores *in-place* y continúa hasta que `esi >= edi`. Devuelve el puntero original `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

Utiliza **dos punteros convergentes (`esi` y `edi`) sobre el mismo búfer** (*in-place*):

* Si `[esi]` no es dígito (`'0'..'9'`), avanza `esi`.
* Si `[edi]` no es dígito (`'0'..'9'`), retrocede `edi`.
* Cuando ambos apuntan a dígitos con `esi < edi`, intercambia `[esi]` y `[edi]`, luego hace `inc esi` y `dec edi`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./reversedig "a1b2c3d4"
./reversedig "año 2026 - cod 99"
./reversedig "sin-digitos"