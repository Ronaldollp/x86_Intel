// Bloque de cabeceras: incluye la E/S estándar de C y la cabecera de replnum.
#include <stdio.h> // Proporciona printf para mostrar mensajes de uso, errores o el resultado en consola.
#include "replnum.h" // Declara char *replnum(char *s, char c) para comprobar tipos en compilación.

// Bloque principal: valida argumentos de línea de comandos, llama a replnum e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 3) { // Comprueba que se hayan pasado al menos la cadena (argv[1]) y el carácter c (argv[2]).
        printf("Usage: %s <string> <char>\n", argv[0]); // Muestra cómo invocar el programa si faltan argumentos.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    char c = argv[2][0]; // Toma el primer carácter del segundo argumento como carácter de reemplazo 'c'.
    if (c == '\0') { // Comprueba que el carácter de reemplazo no esté vacío.
        printf("Invalid replacement character: expected a non-empty character.\n"); // Informa si argv[2] es "".
        return -1; // Sale con código -1 ante un carácter vacío.
    } // Fin de la validación de c.

    char *result = replnum(argv[1], c); // Llama a replnum pasando la cadena y c, guardando el puntero retornado.
    printf("%s\n", result); // Imprime la cadena resultante seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.