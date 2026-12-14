// Bloque de cabeceras: incluye E/S estándar de C y la cabecera de leavelongestnum.
#include <stdio.h> // Proporciona printf y sscanf para salida por consola y lectura numérica de argumentos.
#include "leavelongestnum.h" // Declara char *leavelongestnum(char *s, int n) para comprobar tipos en compilación.

// Bloque principal: valida argumentos, lee n con sscanf, invoca leavelongestnum e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 2) { // Comprueba que se haya pasado al menos la cadena de entrada en argv[1].
        printf("Usage: %s <string> [n]\n", argv[0]); // Muestra cómo ejecutar el programa si falta la cadena.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    int n = 0; // Inicializa n en 0 por defecto si no se pasa un segundo parámetro.
    if (argc >= 3 && sscanf(argv[2], "%d", &n) != 1) { // Si hay argv[2], intenta leerlo como entero con sscanf.
        printf("Invalid n: expected an integer.\n"); // Informa si argv[2] no es un entero válido.
        return -1; // Sale con código -1 ante un valor inválido.
    } // Fin de la lectura opcional de n.

    char *result = leavelongestnum(argv[1], n); // Llama a leavelongestnum pasando la cadena y n, guardando el puntero retornado.
    printf("%s\n", result); // Imprime la secuencia más larga de dígitos seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.