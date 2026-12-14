// Bloque de cabeceras: incluye la E/S estándar de C y la cabecera de gethex.
#include <stdio.h> // Proporciona printf para mostrar mensajes de uso o el número escaneado.
#include "gethex.h" // Declara unsigned int gethex(char *s) para comprobar tipos en compilación.

// Bloque principal: valida el argumento de entrada, llama a gethex e imprime el resultado hexadecimal/sin signo.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 2) { // Comprueba que se haya pasado la cadena de entrada en argv[1].
        printf("Usage: %s <string>\n", argv[0]); // Muestra cómo ejecutar el programa si falta la cadena.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    unsigned int value = gethex(argv[1]); // Llama a gethex sobre argv[1] y guarda el entero sin signo obtenido.
    printf("%u (0x%X)\n", value, value); // Imprime el valor decimal sin signo y su representación hexadecimal en mayúsculas.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.