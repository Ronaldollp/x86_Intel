// Bloque de cabeceras: incluye E/S estándar de C y la cabecera de remnth.
#include <stdio.h> // Proporciona printf y sscanf para salida en consola y lectura numérica de argumentos.
#include "remnth.h" // Declara char *remnth(char *s, int n) para comprobar tipos en compilación.

// Bloque principal: valida argumentos, lee n con sscanf, invoca a remnth e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 3) { // Comprueba que se hayan pasado al menos el programa, la cadena y n.
        printf("Usage: %s <string> <n>\n", argv[0]); // Muestra cómo ejecutar el programa si faltan argumentos.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    int n = 0; // Almacena el valor entero de n convertido desde argv[2].
    if (sscanf(argv[2], "%d", &n) != 1 || n < 1) { // Lee n con sscanf y verifica que sea un entero válido >= 1.
        printf("Invalid n: expected a positive integer (>= 1).\n"); // Informa si n no es válido o es menor que 1.
        return -1; // Sale con código -1 ante un valor inválido de n.
    } // Fin de la validación de n.

    char *result = remnth(argv[1], n); // Llama a remnth pasando la cadena y n, guardando el puntero retornado.
    printf("%s\n", result); // Imprime la cadena modificada seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.