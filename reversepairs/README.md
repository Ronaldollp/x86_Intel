# reversepairs — Intercambiar caracteres por pares (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, intercambia cada par adyacente de caracteres (`s[0]<->s[1]`, `s[2]<->s[3]`, ...) *in-place* dejando un eventual último carácter impar sin cambios y muestra el resultado por consola.

## Estructura del proyecto

* `reversepairs.h`: cabecera con la declaración de `char *reversepairs(char *s)`.
* `reversepairs.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento, invoca a `reversepairs` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos un argumento (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Intercambio por pares en ensamblador (`reversepairs.s`)**: recorre `s` avanzando `esi` de 2 en 2 bytes; en cada paso verifica que ni `[esi]` ni `[esi + 1]` sean el terminador nulo `'\0'`, intercambia ambos bytes *in-place* y devuelve el puntero original `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

El algoritmo avanza un puntero `esi` a saltos de 2 posiciones mientras queden al menos dos caracteres no nulos:

* Lee `al = [esi]` y comprueba `al != 0`.
* Lee `bl = [esi + 1]` y comprueba `bl != 0`.
* Intercambia `[esi] = bl` y `[esi + 1] = al`, luego hace `add esi, 2`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./reversepairs "abcdef"
./reversepairs "abcde"
./reversepairs ""