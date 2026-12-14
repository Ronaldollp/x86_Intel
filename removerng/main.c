// Bloque de cabeceras: incluye la entrada/salida estándar de C y la declaración de la función en ensamblador.
#include <stdio.h> // Permite usar printf para mostrar mensajes de uso, errores o el resultado final en la terminal.
#include "removerng.h" // Declara char *removerng(char *s, char a, char b) para que el compilador verifique tipos al llamarla desde main.

// Bloque principal de ejecución: valida los argumentos de línea de comandos, invoca removerng e imprime el resultado.
int main(int argc, char *argv[]) { // Función principal: argc indica cuántos argumentos se pasaron (incluido el nombre del programa) y argv contiene cada texto.
    if (argc < 4) { // Verifica que existan al menos 4 elementos en argv: programa, cadena, carácter inicial 'a' y carácter final 'b'.
        printf("Usage: %s <string> <char_a> <char_b>\n", argv[0]); // Informa al usuario cómo invocar el programa (argv[0] es el nombre del ejecutable).
        return -1; // Finaliza el programa con código de error -1 porque faltan parámetros necesarios para operar.
    } // Fin de la comprobación del número de argumentos.

    char a = argv[2][0]; // Toma el primer carácter del segundo argumento como límite inferior 'a' del rango a eliminar.
    char b = argv[3][0]; // Toma el primer carácter del tercer argumento como límite superior 'b' del rango a eliminar.

    if (a >= b) { // Comprueba que 'a' sea estrictamente menor que 'b', tal como especifica el enunciado del ejercicio (a < b).
        printf("Invalid range: expected char_a < char_b.\n"); // Muestra un mensaje claro si el rango está invertido o vacío.
        return -1; // Sale con -1 para no ejecutar la función con un rango inválido.
    } // Fin de la validación del rango de caracteres.

    char *result = removerng(argv[1], a, b); // Llama a la función en ensamblador pasando la cadena (argv[1]) y los límites a y b, guardando el puntero retornado.
    printf("%s\n", result); // Imprime en consola la cadena resultante seguida de un salto de línea.

    return 0; // Devuelve 0 al sistema operativo para indicar que el programa terminó correctamente.
} // Fin de la función main.