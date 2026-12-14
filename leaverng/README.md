# leaverng — Conservar caracteres en un rango ASCII (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto y dos caracteres límite (`a` y `b`, con `a < b`), conserva únicamente los caracteres cuyo código ASCII esté dentro del rango `[a, b]` (inclusive), elimina el resto compactando la cadena *in-place* y muestra el resultado por consola.

## Estructura del proyecto

* `leaverng.h`: cabecera con la declaración de `char *leaverng(char *s, char a, char b)`.
* `leaverng.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida argumentos, llama a `leaverng` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que haya al menos tres argumentos (`cadena`, `char_a`, `char_b`) y que `a < b`. Si no se cumple, muestra un mensaje y retorna `-1`.
2. **Filtrado en ensamblador (`leaverng.s`)**: recorre `s` hasta `'\0'`, conserva solo los caracteres con `a <= c <= b` sobre el mismo búfer (*in-place*), omite los demás, añade `'\0'` al final y devuelve `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

Utiliza **dos punteros sobre el mismo búfer** (*in-place*): `esi` avanza leyendo cada byte (`al`) y `edi` avanza únicamente cuando el carácter cumple `al >= dl` y `al <= dh`. Al llegar a `'\0'`, escribe `0` en `[edi]` y devuelve `s`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./leaverng "a1b2c3d4e5" 0 9
./leaverng "Hola Mundo 2026" A Z
./leaverng "sin-rango" 0 9