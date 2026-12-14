# remrep — Eliminación de repeticiones de caracteres (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, elimina las repeticiones consecutivas de caracteres compactando la cadena sobre el mismo búfer (*in-place*) y muestra el resultado por consola.

## Estructura del proyecto

* `remrep.h`: cabecera con la declaración de `char *remrep(char *s)`.
* `remrep.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento de entrada, llama a `remrep` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya proporcionado una cadena (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Compactación en ensamblador (`remrep.s`)**: recorre `s` hasta `'\0'`, conserva el primer carácter de cada secuencia de caracteres iguales consecutivos, descarta las repeticiones contiguas, escribe el terminador nulo `'\0'` al final y devuelve el puntero original `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

Utiliza **dos punteros sobre el mismo búfer** (*in-place*) y un registro (`dl`) para recordar el último carácter conservado:

* **Puntero de lectura (`esi`)**: avanza byte a byte leyendo el carácter actual (`al`).
* **Puntero de escritura (`edi`)**: apunta a la siguiente posición libre donde se guardará un carácter no repetido consecutivamente.
* **Último carácter conservado (`dl`)**: se compara con `al` en cada paso; si `al == dl`, se omite sin avanzar `edi`.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./remrep aaabbcddd
./remrep "hello   world!!!"
./remrep ""