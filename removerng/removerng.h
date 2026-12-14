// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REMOVERNG_H_ // Comprueba si la macro REMOVERNG_H_ aún no está definida.
#define REMOVERNG_H_ // Define REMOVERNG_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que elimina caracteres en [a, b] in-place y devuelve el puntero original s.
char *removerng(char *s, char a, char b); // Define nombre, argumentos (cadena s y límites a, b) y tipo de retorno (char *) para C.

#endif // REMOVERNG_H_ // Cierra el bloque condicional iniciado con #ifndef REMOVERNG_H_.