// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef LEAVELONGESTNUM_H_ // Comprueba si la macro LEAVELONGESTNUM_H_ aún no está definida.
#define LEAVELONGESTNUM_H_ // Define LEAVELONGESTNUM_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que deja solo la secuencia más larga de dígitos decimales en s.
char *leavelongestnum(char *s, int n); // Indica al compilador C el nombre, argumentos (cadena s y parámetro n) y tipo de retorno (char *).

#endif // LEAVELONGESTNUM_H_ // Cierra el bloque condicional iniciado con #ifndef LEAVELONGESTNUM_H_.