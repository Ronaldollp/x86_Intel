# reverselet — Invertir el orden de las letras (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, invierte únicamente el orden de las letras (`'A'`–`'Z'` y `'a'`–`'z'`) dejando el resto de caracteres (dígitos, espacios, signos, etc.) en sus lugares originales y muestra el resultado por consola.

## Estructura del proyecto

* `reverselet.h`: cabecera con la declaración de `char *reverselet(char *s)`.
* `reverselet.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento, invoca a `reverselet` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos un argumento (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Inversión de letras en ensamblador (`reverselet.s`)**: sitúa `esi` al inicio de `s` y `edi` en el último carácter de la cadena. Avanza `esi` y retrocede `edi` saltando caracteres que no estén en `'A'..'Z'` ni `'a'..'z'`; cuando ambos apuntan a letras y `esi < edi`, intercambia sus valores *in-place* y continúa hasta que `esi >= edi`. Devuelve el puntero original `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

Utiliza **dos punteros convergentes (`esi` y `edi`) sobre el mismo búfer** (*in-place*):

* Si `[esi]` no es letra (`is_alpha_al` devuelve `ZF=0`), avanza `esi`.
* Si `[edi]` no es letra (`is_alpha_al` devuelve `ZF=0`), retrocede `edi`.
* Cuando ambos apuntan a letras con `esi < edi`, intercambia `[esi]` y `[edi]`, luego hace `inc esi` y `dec edi`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./reverselet "a1b2c3d4"
./reverselet "hola 2026 mundo"
./reverselet "1234-5678"