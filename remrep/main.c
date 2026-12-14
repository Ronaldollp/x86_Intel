// Bloque de cabeceras: incluye E/S estándar de C y la cabecera de remrep.
#include <stdio.h> // Proporciona printf para mostrar mensajes de uso o el resultado por consola.
#include "remrep.h" // Declara char *remrep(char *s) para comprobar tipos en compilación.

// Bloque principal: valida el argumento de entrada, llama a remrep e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 2) { // Comprueba que se haya pasado al menos la cadena de entrada en argv[1].
        printf("Usage: %s <string>\n", argv[0]); // Muestra cómo invocar el programa si falta el argumento.
        return -1; // Termina con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    char *result = remrep(argv[1]); // Invoca la rutina en ensamblador sobre argv[1] y guarda el puntero devuelto.
    printf("%s\n", result); // Imprime la cadena sin repeticiones consecutivas seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.