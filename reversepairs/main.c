// Bloque de cabeceras: incluye la E/S estándar de C y la cabecera de reversepairs.
#include <stdio.h> // Proporciona printf para mostrar mensajes de uso o el resultado por consola.
#include "reversepairs.h" // Declara char *reversepairs(char *s) para comprobar tipos en compilación.

// Bloque principal: valida el argumento de entrada, llama a reversepairs e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 2) { // Comprueba que se haya pasado la cadena de entrada en argv[1].
        printf("Usage: %s <string>\n", argv[0]); // Muestra cómo ejecutar el programa si falta la cadena.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    char *result = reversepairs(argv[1]); // Llama a reversepairs sobre argv[1] y guarda el puntero devuelto.
    printf("%s\n", result); // Imprime la cadena con los pares intercambiados seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.