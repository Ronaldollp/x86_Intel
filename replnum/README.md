# replnum — Reemplazar cada secuencia de dígitos por un carácter (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto y un carácter `c`, reemplaza cada secuencia contigua de dígitos decimales (`'0'`–`'9'`) por un único carácter `c` compactando la cadena *in-place* y muestra el resultado por consola.

## Estructura del proyecto

* `replnum.h`: cabecera con la declaración de `char *replnum(char *s, char c)`.
* `replnum.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida argumentos, invoca a `replnum` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que haya al menos dos argumentos (`cadena` y `char`) y que el carácter de reemplazo no esté vacío. Si no se cumple, muestra un mensaje y retorna `-1`.
2. **Reemplazo en ensamblador (`replnum.s`)**: recorre `s` hasta `'\0'`. Cuando encuentra un dígito `'0'..'9'`, escribe una sola vez el carácter `c` en `[edi]`, avanza `edi` y consume el resto de los dígitos contiguos de esa secuencia con `esi` sin escribir más copias de `c`. Los demás caracteres se copian tal cual, se añade `'\0'` al final y se devuelve `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

Utiliza **dos punteros sobre el mismo búfer** (*in-place*) y `dl` para almacenar `c`:

* **Lectura (`esi`) y escritura (`edi`)**: si el byte leído no es `'0'..'9'`, se copia en `[edi]` y avanzan ambos punteros.
* **Colapso de racha numérica (`skip_digits`)**: al detectar un dígito, se escribe `dl` en `[edi]`, se incrementa `edi` y se avanza `esi` mientras siga habiendo dígitos `'0'..'9'`, volviendo luego a `scan_loop` con el primer carácter fuera de la racha.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./replnum "a123b45c6" "#"
./replnum "item10-item200" X
./replnum "sin-digitos" "*"