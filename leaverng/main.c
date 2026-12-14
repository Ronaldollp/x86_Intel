// Bloque de cabeceras: incluye la E/S estándar de C y la cabecera de leaverng.
#include <stdio.h> // Proporciona printf para mostrar mensajes de uso, errores o el resultado en consola.
#include "leaverng.h" // Declara char *leaverng(char *s, char a, char b) para comprobar tipos en compilación.

// Bloque principal: valida argumentos de línea de comandos, llama a leaverng e imprime el resultado.
int main(int argc, char *argv[]) { // Recibe el número de argumentos (argc) y el arreglo de cadenas (argv).
    if (argc < 4) { // Comprueba que existan al menos 4 elementos en argv: programa, cadena, char_a y char_b.
        printf("Usage: %s <string> <char_a> <char_b>\n", argv[0]); // Muestra cómo invocar el programa si faltan argumentos.
        return -1; // Finaliza con código -1 por falta de parámetros.
    } // Fin de la comprobación de argc.

    char a = argv[2][0]; // Toma el primer carácter del segundo argumento como límite inferior 'a'.
    char b = argv[3][0]; // Toma el primer carácter del tercer argumento como límite superior 'b'.

    if (a >= b) { // Verifica que el rango cumpla a < b según el enunciado del ejercicio.
        printf("Invalid range: expected char_a < char_b.\n"); // Informa si a no es estrictamente menor que b.
        return -1; // Sale con código -1 ante un rango inválido.
    } // Fin de la validación del rango.

    char *result = leaverng(argv[1], a, b); // Llama a la función en ensamblador y guarda el puntero devuelto.
    printf("%s\n", result); // Imprime la cadena resultante seguida de un salto de línea.

    return 0; // Indica que el programa finalizó correctamente.
} // Fin de main.