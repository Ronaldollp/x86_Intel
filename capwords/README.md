# capwords — Capitalizar el primer carácter de cada palabra (x86 32-bit + C)

Programa híbrido en **C** y **ensamblador x86 de 32 bits (NASM)** que recibe una cadena de texto, pone en mayúscula (`'A'`–`'Z'`) el primer carácter alfabético en minúscula (`'a'`–`'z'`) de cada palabra modificando la cadena *in-place* y muestra el resultado por consola.

## Estructura del proyecto

* `capwords.h`: cabecera con la declaración de `char *capwords(char *s)`.
* `capwords.s`: implementación en ensamblador x86 de 32 bits (`elf32`, NASM) conforme a la convención System V i386.
* `main.c`: programa principal en C que valida el argumento, invoca a `capwords` y muestra la salida.
* `Makefile`: automatiza compilación, ensamblado, enlazado (`-m32`, `-z noexecstack`) y limpieza.

## Qué hace el programa

1. **Validación en C (`main.c`)**: verifica que se haya pasado al menos un argumento (`argc >= 2`). Si falta, muestra el modo de uso y retorna `-1`.
2. **Capitalización en ensamblador (`capwords.s`)**: recorre `s` hasta `'\0'` usando `ebx` como indicador de estado (`0` = fuera de palabra, `1` = dentro de palabra). Ante un separador (`' '`, `'\t'`, `'\n'`, `'\r'`), pone `ebx = 0`. Ante el primer carácter no separador con `ebx == 0`, activa `ebx = 1` y, si está en `'a'..'z'`, le resta `32` para convertirlo a `'A'..'Z'`. Devuelve el puntero original `s` en `eax`.
3. **Salida en C (`main.c`)**: imprime la cadena resultante y retorna `0`.

## Funcionamiento algorítmico

Utiliza una **máquina de estados de dos valores en `ebx`** sobre el mismo búfer (*in-place*):

* **Separador (`is_sep`)**: fija `ebx = 0`.
* **Inicio de palabra (`ebx == 0` y no separador)**: fija `ebx = 1`; si el byte está en `'a'..'z'`, aplica `sub byte [esi], 32`.
* **Continuación de palabra (`ebx == 1` y no separador)**: avanza sin alterar el carácter.

* **Complejidad temporal**: $O(n)$, donde $n$ es la longitud de `s`.
* **Complejidad espacial auxiliar**: $O(1)$.

## Compilación y ejecución

```bash
make clean && make
./capwords "hola mundo desde x86"
./capwords "   varios   espacios   aqui  "
./capwords "123abc def456"