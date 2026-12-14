// Bloque de cabeceras: incluye E/S estándar de C y la cabecera de leavelastndig.
#include <stdio.h> // Proporciona printf y sscanf para salida por consola y conversión del argumento n.
#include "leavelastndig.h" // Declara char *leavelastndig(char *s, int n) para comprobar tipos en compilación.

// Bloque principal: valida argumentos, convierte n con sscanf, invoca leavelastndig e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 3) { // Comprueba que se hayan pasado al menos el programa, la cadena y n.
        printf("Usage: %s <string> <n>\n", argv[0]); // Muestra el formato correcto de ejecución si faltan argumentos.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    int n = 0; // Almacena el entero n leído desde argv[2].
    if (sscanf(argv[2], "%d", &n) != 1 || n < 0) { // Convierte argv[2] a entero con sscanf y verifica que n >= 0.
        printf("Invalid n: expected a non-negative integer (>= 0).\n"); // Informa si n no es válido o es negativo.
        return -1; // Sale con código -1 ante un valor inválido de n.
    } // Fin de la validación de n.

    char *result = leavelastndig(argv[1], n); // Llama a leavelastndig pasando la cadena y n, guardando el puntero retornado.
    printf("%s\n", result); // Imprime la cadena resultante seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.