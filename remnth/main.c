// Bloque de cabeceras: incluye E/S estándar de C y la cabecera de la función remnth.
#include <stdio.h> // Proporciona printf y sscanf para entrada/salida y lectura numérica desde argumentos.
#include "remnth.h" // Declara char *remnth(char *s, int n) para comprobar tipos en compilación.

// Bloque principal: valida argumentos, convierte n con sscanf, llama a remnth e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 3) { // Verifica que se hayan pasado al menos el programa, la cadena (argv[1]) y n (argv[2]).
        printf("Usage: %s <string> <n>\n", argv[0]); // Muestra el formato correcto de ejecución si faltan argumentos.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    int n = 0; // Variable donde se almacenará el valor entero de n leído desde argv[2].
    if (sscanf(argv[2], "%d", &n) != 1 || n < 1) { // Convierte argv[2] a entero con sscanf y valida que n sea al menos 1.
        printf("Invalid n: expected a positive integer (>= 1).\n"); // Informa si argv[2] no es un entero válido o es menor que 1.
        return -1; // Termina con código -1 ante un valor de n inválido.
    } // Fin de la validación de n.

    char *result = remnth(argv[1], n); // Invoca la rutina en ensamblador pasando la cadena y n, guardando el puntero devuelto.
    printf("%s\n", result); // Imprime la cadena modificada seguida de un salto de línea.

    return 0; // Indica ejecución correcta al sistema operativo.
} // Fin de main.