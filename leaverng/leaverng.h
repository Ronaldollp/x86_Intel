// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef LEAVERNG_H_ // Comprueba si la macro LEAVERNG_H_ aún no está definida.
#define LEAVERNG_H_ // Define LEAVERNG_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que conserva solo caracteres en [a, b] in-place y devuelve s.
char *leaverng(char *s, char a, char b); // Define nombre, parámetros (cadena s y límites a, b) y tipo de retorno (char *) para C.

#endif // LEAVERNG_H_ // Cierra el bloque condicional iniciado con #ifndef LEAVERNG_H_.